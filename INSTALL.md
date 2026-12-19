# Installation

> **Prerequisite:** be on the latest MIUI firmware for your device before flashing.
> Flashing this ROM on top of a very old MIUI (e.g. Android 10) causes a bootloop.

## Quick start (3 steps)

1. Download **all parts** of the latest release into one folder.
2. **Join** them into one zip and verify it.
3. Flash from **recovery** (USB OTG is the easiest way).

## 1) Download

From the [Releases](../../releases) page download **every part** (`.00.part`, `.01.part`, `.02.part`, ...)
into the same folder, e.g. `C:\tucana`.

## 2) Join the parts

**Ready-to-use script (recommended):** download [join_parts.ps1](join_parts.ps1) (Windows) or
[join_parts.sh](join_parts.sh) (Linux/macOS) into the folder with the parts and run:

```powershell
.\join_parts.ps1 -dir C:\tucana -sha <sha256-from-release-notes>
```
```bash
./join_parts.sh /path/to/parts rom.zip <sha256-from-release-notes>
```

It joins the parts and verifies the sha256 for you.

**Manual alternative:**

**Windows (PowerShell):**
```powershell
$dir = 'C:\tucana'; $out = Join-Path $dir 'rom.zip'
$dst = [IO.File]::Create($out)
Get-ChildItem $dir -Filter '*.part' | Sort-Object Name | ForEach-Object {
  $src = [IO.File]::OpenRead($_.FullName); $src.CopyTo($dst); $src.Close()
}
$dst.Close()
```

**Linux / macOS:**
```bash
cat $(ls *.part | sort) > rom.zip
```

## 3) Verify (recommended)

The sha256 is in the release notes and in `tucana.json` (`completa.sha256`).

```powershell
Get-FileHash rom.zip -Algorithm SHA256
```

## 4) Flash

You need a custom recovery: **eRecovery** (included in the ROM) or a TWRP-based recovery.

**A) USB OTG (easiest)**
1. Copy `rom.zip` to a USB drive (exFAT or FAT32 if it fits).
2. Boot to recovery.
3. `Apply update` -> choose the file from the USB drive.

**B) adb sideload**
1. Boot to recovery -> `Apply update` -> `Apply from ADB`.
2. On the PC:
```powershell
adb devices          # should show: <serial> sideload
adb sideload rom.zip
```
Progress may look stuck around 47%; it is done when `Total xfer: 1.00x` appears.

3. When it finishes: **Reboot -> System**. First boot may take 2-5 minutes.

## Notes

- The package includes an APatch-patched `boot.img` - no separate root flash is needed.
- The ROM zip writes the matching recovery itself, so a ROM update refreshes your recovery automatically.
  Flash a recovery manually only on a fresh setup or if it got lost:
  `fastboot flash recovery recovery-oneui-0.17.img` (bootloader fastboot, then Power + Volume Up to enter it).
- The OTA app checks for and downloads new builds over WiFi (resumable, sha256-verified) -
  installing is still done from recovery or USB.
- `/data` is kept. For a clean install, do a factory reset first.
- Recovery can read the USB drive but not the internal storage while `/data` is encrypted -
  keep the zip on USB or sideload it.
- Never flash `recovery` in the same fastbootd session as `system` - reboot in between.
