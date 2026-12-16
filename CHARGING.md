# Charging test - G15 + dtbo charge fix (2026-12-16)

## Summary

The `bq2597x` charge pump works and the battery-side current limit can be raised
from the stock 2 A. With the modified `dtbo` the phone charged from 5% to 100%
in **1 h 46 min**, peaking at **3.9 A (~15 W)** into the battery.

## Environment

- Device: tucana (Mi Note 10), One UI 8 port, G15 system image
- Kernel: 4.14.357-openela-perf (CONFIG_BQ2597X_CHARGE_PUMP=y, CONFIG_QPNP_SMB5=y)
- Charger: 67 W USB-PD adapter (9 V contract, 3 A available)
- Main charger: pm6150 (SMB5); charge pump: TI bq2597x
- Battery: unverified by the fuel gauge (`authentic=0`), reported health ~75%

## dtbo change

The charger parameters live in the `dtbo` partition (32 MB, single DTB):

- `mi,fcc-batt-unverify-ua` = `0x1e8480` (2,000,000 uA) in stock
- changed to `0x44aa20` (4,500,000 uA) in `dtbo_test.img`
- Previous value `0x3567e0` (3,500,000 uA) exists as `dtbo_test_35.img`

Backup and restore:

```
fastboot flash dtbo dtbo_orig.img   # original, sha256 7089EC2F...
```

The stock image is 96 KB padded to the 96 KB partition; the fixed DTB is the same size.

## Timeline (charger connected 04:40)

| Time | Level | Battery current | Notes |
|---|---|---|---|
| 04:40 | 5% | 3.9 A (peak) | PD 9 V, pump ~2.0 A, temp 16 C |
| 04:57 | 37% | ~3.0 A | fcc stepped down 3.9 -> 3.1 A |
| 05:11 | 64% | ~2.9 A | temp ~29 C |
| 05:33 | 87% | ~1.7 A | PD dropped back to 5 V, pump off (CV) |
| 05:45 | 92% | ~1.2 A | taper |
| 06:26 | 100% | ~0.35 A | trickle |

## Observations

- Charge pump runs in 2:1 mode: ~8.5 V / 1.1-2.0 A in, ~4.4 V / 2-3.9 A out.
- The driver still caps the current with its step-charging / thermal tables after the
  battery reaches ~4.4 V; the `dtbo` limit is the ceiling, not a constant current.
- Pushing `main/force_main_icl` to 2 A caused a PD renegotiation to 5 V
  (pm6150 AICL protection) - the system recovered by itself. Do not force the input limit.
- Without the pump (stock path) the phone charges at ~0.55 A at high level;
  with the pump enabled it roughly doubles.
- `constant_charge_current` is read-only; `force_main_fcc`, `step_charging_enabled`
  and the Samsung `super_fast_charging` setting had no effect on it.

## How to reproduce

```
# enable pump and monitor (root, charger connected, battery < 80%)
sh charge_ctrl.sh pump_on
# optional current step test
sh charge_ctrl.sh boost 2000000 3000000
# revert
sh charge_ctrl.sh restore
```

`charge_ctrl.sh` and `charge_mon.sh` are in `tucana-ai/scripts/` of this repository.

## Risks

- The battery is not authenticated and its health is degraded; high currents
  accelerate wear. Values above 3.5 A are for testing, not daily use.
- The fix is not part of the G15 ROM zip - it is flashed separately (`dtbo`).
- Keep the original `dtbo` backup; a bad write prevents boot (recoverable via fastboot).
