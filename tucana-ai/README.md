# Tucana One UI 8 AI build - scripts and documentation

Xiaomi Mi Note 10 (tucana) - One UI 8 (Android 16) port AI/feature build.

Base ROM: chemusqui1's One UI 8 port (XMF4XXXS1AZK9).

Device identity:
- Base firmware / Samsung model: Galaxy A73 5G (SM-A736B, `a73xq`) - One UI 8.0
- Store identity (`ro.product.*`, for AI-enabled Galaxy Store variants): SM-S901B (Galaxy S22, `r0sxxx`)
- Hardware: Xiaomi Mi Note 10 (tucana) - Snapdragon 730G

This repo stores only scripts and documentation - **no ROM binaries**.

- `docs/ROM_CHANGES.md` - full change log (what was added/removed, known issues, TODO)
- `docs/RELEASE_NOTES_EN.md` - release notes draft
- `docs/DUYURU_TR_EN.md` - announcement draft (TR/EN)
- `scripts/` - build pipeline (erofs repack, sdat conversion, zip rebuild, framework smali patches)

Developer: skizilisik (selcukk@live.com)

Credits:
- Upstream OTA provider: chemusqui1 (github.com/chemusqui1/ota_provider) - base One UI 8 port for tucana.
- Samsung One UI firmware/apps: proprietary, (c) Samsung Electronics (not redistributed here).
- License: no license declared upstream; scripts/docs added in this fork are (c) skizilisik unless stated otherwise.
