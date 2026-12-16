# Charging test - G15 + dtbo charge fix (2026-12-16)

Real device data, logged every 15 s from the phone
(`tucana-ai/logs/charge_curve_20261216.log`, 1878 samples).

## Summary

The `bq2597x` charge pump works and the battery-side current limit can be raised
from the stock 2 A. With the modified `dtbo`, 5% -> 100% took **1 h 37 min 44 s**,
peaking at **3.92 A** into the battery.

## Environment

- Device: tucana (Mi Note 10), One UI 8 port, G15 system image
- Kernel: 4.14.357-openela-perf (CONFIG_BQ2597X_CHARGE_PUMP=y, CONFIG_QPNP_SMB5=y)
- Charger: 67 W USB-PD adapter (9 V contract)
- Main charger: pm6150 (SMB5); charge pump: TI bq2597x
- Battery: unverified by the fuel gauge (`authentic=0`), reported health ~75%

## dtbo change

Charger parameters live in the `dtbo` partition (32 MB, single DTB):

- `mi,fcc-batt-unverify-ua` = `0x1e8480` (2,000,000 uA) in stock
- changed to `0x44aa20` (4,500,000 uA) in `dtbo_test.img`
- intermediate `0x3567e0` (3,500,000 uA) exists as `dtbo_test_35.img`

```
# restore the original
fastboot flash dtbo dtbo_orig.img   # sha256 7089EC2F...
```

## Measured timeline (charger connected 04:40:37)

| Milestone | Time | Elapsed |
|---|---|---|
| 5% (start) | 04:40:37 | - |
| 25% | 04:51:13 | 10 min 36 s |
| 50% | 05:04:06 | 23 min 29 s |
| 75% | 05:17:44 | 37 min 07 s |
| 90% | 05:38:26 | 57 min 49 s |
| **100%** | **06:18:21** | **1 h 37 min 44 s** |

- Peak battery current: **3.92 A** (at 5%)
- Battery temperature: 17.6 C -> max **29.8 C**
- After reaching 100% the charger kept trickling until 07:06 (total USB-PD log 2 h 26 min):
  the fuel gauge never reports `charge_done` because `charge_counter` stays below `charge_full`.

## Verified revert / re-apply

- Revert from the app (downloads `dtbo_orig.img` from the release, sha256 check, `dd`): after reboot
  `dtbo` = `7089EC2F...`, `constant_charge_current` = 2,000,000 -> **OK**
- Re-apply (`dtbo_test.img`): after reboot `dtbo` = `C8CCF11B...`, runtime limit 4.1 A -> **OK**
- The app's reboot action now uses `svc power reboot` (plain `reboot` silently failed under `su`).

## Observations

- Charge pump runs in 2:1 mode: ~8.5 V / 1.1-2.0 A in, ~4.4 V / 2-3.9 A out.
- The driver still caps the current with its step-charging / thermal tables after the
  battery reaches ~4.4 V; the `dtbo` limit is the ceiling, not a constant current.
- Pushing `main/force_main_icl` to 2 A caused a PD renegotiation to 5 V
  (pm6150 AICL protection) - do not force the input limit.
- Without the pump (stock path) the phone charges at ~0.55 A at high level.
- `constant_charge_current` is read-only; `force_main_fcc`, `step_charging_enabled`
  and the Samsung `super_fast_charging` setting had no effect on it.

## How to reproduce

```
sh charge_ctrl.sh pump_on          # enable pump and monitor
sh charge_ctrl.sh boost 2000000 3000000   # optional current step test
sh charge_ctrl.sh restore          # revert
```

`charge_ctrl.sh` and `charge_mon.sh` are in `tucana-ai/scripts/`.

## Risks

- The battery is not authenticated and its health is degraded; high currents
  accelerate wear.
- The fix is not part of the G15 ROM zip - it is flashed separately (`dtbo`).
- Keep the original `dtbo` backup; a bad write prevents boot (recoverable via fastboot).
