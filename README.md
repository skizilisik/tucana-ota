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

## Notes

- This repo stores only scripts, documentation and OTA metadata - **no ROM binaries**.
- ROM zip releases are published under [Releases](../../releases) (split into <2 GB parts).

Developer: skizilisik (selcukk@live.com)
