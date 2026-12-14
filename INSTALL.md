# Kurulum / Installation

## 1) İndir / Download
[Releases](../../releases) sayfasından son sürümün **tüm parçalarını** indir (ör. 3 parça: `.00.part`, `.01.part`, `.02.part`). Hepsini aynı klasöre koy.
Download **all parts** of the latest release into the same folder.

## 2) Birleştir / Join

**Windows (PowerShell):**
```powershell
$dir = 'C:\indirilen\klasor'; $out = Join-Path $dir 'rom.zip'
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

## 3) (İsteğe bağlı) Doğrula / Verify
Zip boyutu ve sha256, release notlarında yazar. Örnek:
```powershell
Get-FileHash rom.zip -Algorithm SHA256
```
G12: `098FF48CB1F105FF2294FC9B4DED79DA8985C3C9AD82C77235C1E43286C7DF95` (5.692.472.277 bayt)

## 4) Flaşla / Flash
- Telefonu TWRP / custom recovery'ye al.
- **Install / Apply update** ekranını aç.
- Zip'i seç  **veya** PC'den sideload:
  - TWRP: `Advanced → ADB Sideload → Swipe`
  - PC: `adb sideload rom.zip`
- İşlem bitince **Reboot → System**.

İlk açılış 2-5 dakika sürebilir / First boot may take 2-5 minutes.

## Notlar
- Pakete `boot.img` (APatch'li) dahildir; ayrıca root flaşlamak gerekmez.
- Kurulum sonrası özel recovery ezilebilir; gerekirse fastboot ile yeniden flaşla.
- `/data` korunur; temiz kurulum için önce `Factory reset` yap.
