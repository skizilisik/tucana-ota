# Parcalari birlestir + dogrula
# Kullanim:  .\join_parts.ps1 -dir C:\tucana -sha <beklenen_sha256>
param(
  [string]$dir = ".",
  [string]$out = "rom.zip",
  [string]$sha = ""
)
$parts = Get-ChildItem $dir -Filter '*.part' | Sort-Object Name
if (-not $parts) { Write-Host "HATA: .part dosyasi bulunamadi ($dir)"; exit 1 }
Write-Host ("{0} parca birlestirilecek -> {1}" -f $parts.Count, $out)
$dst = [IO.File]::Create((Join-Path $dir $out))
try {
  foreach ($p in $parts) {
    Write-Host ("  + {0}" -f $p.Name)
    $src = [IO.File]::OpenRead($p.FullName)
    $src.CopyTo($dst)
    $src.Close()
  }
} finally { $dst.Close() }
$h = (Get-FileHash (Join-Path $dir $out) -Algorithm SHA256).Hash.ToLower()
Write-Host "sha256: $h"
if ($sha -and ($h -ne $sha.ToLower())) { Write-Host "HATA: hash uyusmuyor (beklenen: $sha)"; exit 1 }
if ($sha) { Write-Host "HASH OK" } else { Write-Host "Hash'i release notlarindaki degerle karsilastir." }
