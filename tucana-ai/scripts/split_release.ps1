param(
  [string]$Src = 'D:\MiNote10\OneUI8\oneui8-tucana-AI-XMF4XXXS1AZK9-202611161431.zip',
  [string]$NewName = 'oneui8-tucana-AI-XMF4XXXS1AZK9-20261213.zip',
  [string]$OutDir = 'D:\MiNote10\OneUI8\release',
  [long]$PartSize = 2000000000
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir | Out-Null }

# eski parcalari temizle
Get-ChildItem $OutDir -Filter 'oneui8-tucana-AI-*part*' -ErrorAction SilentlyContinue | Remove-Item -Force

$newPath = Join-Path (Split-Path $Src) $NewName
if ($Src -ne $newPath) { Move-Item -Force $Src $newPath }

$fs = [System.IO.File]::OpenRead($newPath)
try {
  $buf = New-Object byte[] (16MB)
  $idx = 0
  while ($fs.Position -lt $fs.Length) {
    $partPath = Join-Path $OutDir ("$NewName.{0:d2}.part" -f $idx)
    $out = [System.IO.File]::Create($partPath)
    try {
      $written = 0
      while ($written -lt $PartSize -and $fs.Position -lt $fs.Length) {
        $toRead = [Math]::Min($buf.Length, $PartSize - $written)
        $n = $fs.Read($buf, 0, $toRead)
        if ($n -le 0) { break }
        $out.Write($buf, 0, $n)
        $written += $n
      }
    } finally { $out.Close() }
    $idx++
  }
} finally { $fs.Close() }

Get-ChildItem $OutDir -Filter '*.part' | Select-Object Name, Length | Format-Table -AutoSize
Get-FileHash $newPath -Algorithm SHA256 | Format-List
