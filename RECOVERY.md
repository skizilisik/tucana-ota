# Recovery options (tucana)

Recovery partition: `/dev/block/by-name/recovery` (128 MB).

## Available recovery images

| Image | Purpose | SHA256 |
|---|---|---|
| `recovery-oneui-0.17.img` | One UI-style recovery with **eRecovery** (known good, currently installed on the test device) | `8BDF22838B4791BCE5C9685FCC6B34FD2BABB92F0ED863D1639378C3E02D1F31` |
| `recovery-debug.img` | TWRP-based debug recovery with full ADB / sideload | `F5E4679385A5D12B...` |
| `recovery-oneui-0.17-oururl.img` | **DO NOT FLASH** - patched OTA URL version that does not boot | `7C1920214DEC15B4...` |

## Flash a recovery (fastboot)

```powershell
adb reboot bootloader
fastboot devices
fastboot flash recovery recovery-oneui-0.17.img
fastboot reboot recovery
```

> **Important:** never flash `recovery` in the same fastbootd session as `system`.
> Reboot between them (this was the cause of a previous boot problem).

## Install the ROM from recovery

1. Boot to recovery.
2. `Apply update` -> `Apply from ADB`.
3. From the PC:

```powershell
adb devices          # should show: <serial>  sideload
adb sideload OneUI8-tucana-AI-XMF4XXXS1AZK9-G15-<stamp>.zip
```

Progress may look stuck around 47%; it is done when `Total xfer: 1.00x` appears.
See [INSTALL.md](INSTALL.md) for joining and verifying the release parts.

## eRecovery (OTA over WiFi)

- eRecovery reads the OTA address from the **installed system's** `build.prop`:
  `ro.port.ota.url=https://raw.githubusercontent.com/skizilisik/tucana-ota/master/tucana.json`
- It downloads the latest full package and flashes it.
- Because the URL comes from the installed system, eRecovery has nothing to read if the system is broken/unbootable.
- eRecovery does **not** keep writes to `/data`, so it is not suitable for the fix package
  (`OneUI8_FIX_RECOVERY.zip` needs TWRP / `recovery-debug.img`).

## Back up the currently installed recovery

```powershell
adb shell su -c 'dd if=/dev/block/by-name/recovery of=/sdcard/recovery_backup.img bs=1048576'
adb pull /sdcard/recovery_backup.img
Get-FileHash recovery_backup.img -Algorithm SHA256
```

## Notes

- Factory reset does **not** erase the IMEI: the ROM zip does not touch modem/efs/nv partitions.
- If the phone is on stock MIUI recovery, flash one of the images above with fastboot first.
- The fix package (`OneUI8_FIX_RECOVERY.zip`) installs the APatch-patched boot, modules and companion APKs
  from sideload; it self-deletes its first-boot script.
