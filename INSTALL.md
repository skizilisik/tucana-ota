# Installation

> **Prerequisite:** be on the latest MIUI firmware for your device before flashing.
> Flashing this ROM on top of a very old MIUI (e.g. Android 10) causes a bootloop.

## 1) Download
From the [Releases](../../releases) page, download **all parts** of the latest release
(e.g. `.00.part`, `.01.part`, `.02.part`) into the same folder.

## 2) Join the parts

**Windows (PowerShell):**
```powershell
$dir = 'C:\path\to\parts'; $out = Join-Path $dir 'rom.zip'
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
The zip size and sha256 are listed in the release notes.
```powershell
Get-FileHash rom.zip -Algorithm SHA256
```

## 4) Flash
- Boot the phone into TWRP / custom recovery.
- Open **Install / Apply update**.
- Select the zip, **or** sideload from your PC:
  - TWRP: `Advanced -> ADB Sideload -> Swipe`
  - PC: `adb sideload rom.zip`
- When it finishes: **Reboot -> System**.

First boot may take 2-5 minutes.

## Notes
- The package includes an APatch-patched `boot.img` - no separate root flash is needed.
- Custom recovery may be overwritten after installing; re-flash it with fastboot if needed.
- `/data` is kept. For a clean install, do a factory reset first.
