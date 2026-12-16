# tucana-ota

OTA provider and build scripts for the **Tucana One UI 8 port** on the Xiaomi Mi Note 10.

## Device identity

| | |
|---|---|
| Hardware | Xiaomi Mi Note 10 (`tucana`), Snapdragon 730G |
| Base firmware / Samsung model | Galaxy A73 5G (`SM-A736B`, `a73xq`) - One UI 8.0 |
| Store identity (`ro.product.*`) | `SM-S901B` (Galaxy S22, `r0sxxx`) - for AI-enabled Galaxy Store variants |

## Repository layout

- `tucana.json` - OTA manifest consumed by the updater app (versions, notes, delta/full package URLs, sha256)
- `vili.json`, `19.1/` - upstream (chemusqui1) assets for other devices
- `tucana-ai/`
  - `docs/ROM_CHANGES.md` - full change log (added/removed, known issues, TODO)
  - `docs/GUNLUK_*.md` - daily build journal (per-build results)
  - `scripts/` - build pipeline (EROFS repack, sdat conversion, zip rebuild, framework smali patches)

## Credits & license

- **OTA provider (upstream):** [chemusqui1/ota_provider](https://github.com/chemusqui1/ota_provider) - this repository is a fork of it.
- **ROM port base:** chemusqui1's One UI 8 port (`XMF4XXXS1AZK9`) for the Xiaomi Mi Note 10.
- **This build and maintenance:** skizilisik (selcukk@live.com).
- **Samsung One UI firmware and applications** are proprietary, (c) Samsung Electronics. They are not redistributed in this repository.
- **License:** the upstream repository declares no license, so this fork keeps the same status. The scripts and documentation added here are (c) skizilisik unless stated otherwise - please keep the attribution above if you reuse them.
- **Open-source tools used:** erofs-utils, img2sdat, brotli, smali/baksmali, apktool, aapt2, Android SDK build-tools - each under its own license.

## Notes

- This repo stores only scripts, documentation and OTA metadata - **no ROM binaries**.
- ROM zip releases are published under [Releases](../../releases) (split into <2 GB parts).

Developer: skizilisik (selcukk@live.com)

## Tucana OTA app

`tucana-ota.apk` is available as a release asset. On-device updater:

- Reads `tucana.json` from `ro.port.ota.url` and shows when a new ROM build is available, with its notes.
- Downloads the release parts, verifies every part's sha256 and the final zip; the download can be cancelled.
- Lists the fixes from `addons.json` (e.g. the charging `dtbo` fix) with description, installed status and Apply / Revert.
- Turkish / English UI, following the phone language.
- Root (APatch) is required to apply fixes and write partitions; checking and downloading updates work without root.
- A full ROM package (5.7 GB) cannot be installed automatically from the app: recovery `/cache` is only 384 MB and `/data` is encrypted. The app points you to eRecovery or `adb sideload`.

### Publishing a fix

Add an entry to `addons.json` (with optional `_tr` translations and a `revert` object):

```json
{ "id": "dtbo-charge", "name": "...", "desc": "...", "target": "dtbo",
  "size": 33554432, "sha256": "...", "url": "https://.../dtbo.img" }
```

The app shows it on the next launch - no app rebuild needed.

## Screenshots

| | | | |
|---|---|---|---|
| <img src="screenshots/settings-1.jpg" width="200"> | <img src="screenshots/settings-2.jpg" width="200"> | <img src="screenshots/settings-3.jpg" width="200"> | <img src="screenshots/home.jpg" width="200"> |
