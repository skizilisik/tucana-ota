param(
  [string]$OutDir = 'D:\MiNote10\OneUI8\release',
  [long]$PartSize = 2000000000
)
$ErrorActionPreference = 'Stop'
$base = 'D:\MiNote10\OneUI8\oneui8-tucana-AI-XMF4XXXS1AZK9-20261213.zip'
$now = Get-Date -Format 'yyyyMMdd-HHmm'
$newName = "oneui8-tucana-AI-XMF4XXXS1AZK9-$now.zip"
$newPath = Join-Path 'D:\MiNote10\OneUI8' $newName
Move-Item -Force $base $newPath
"YENI AD: $newName"

$hash = (Get-FileHash $newPath -Algorithm SHA256).Hash.ToLower()
"SHA256: $hash"
"SHA256: $hash" | Set-Content (Join-Path $OutDir 'ROM_SHA256.txt')

if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir | Out-Null }
Get-ChildItem $OutDir -Filter '*part*' -ErrorAction SilentlyContinue | Remove-Item -Force

$fs = [System.IO.File]::OpenRead($newPath)
try {
  $buf = New-Object byte[] (16MB)
  $idx = 0
  while ($fs.Position -lt $fs.Length) {
    $partPath = Join-Path $OutDir ("$newName.{0:d2}.part" -f $idx)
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

Get-ChildItem $OutDir -Filter '*part*' | ForEach-Object {
  $h = (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower()
  "{0}  {1}  {2}" -f $h, $_.Length, $_.Name
} | Tee-Object -FilePath (Join-Path $OutDir 'PARTS_SHA256.txt')
