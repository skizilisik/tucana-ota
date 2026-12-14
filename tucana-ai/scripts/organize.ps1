param(
  [string]$Root = 'D:\MiNote10\OneUI8'
)
$ErrorActionPreference = 'Continue'
$tools = Join-Path $Root 'build_tools'
$docs  = Join-Path $Root 'docs'
$imgs  = Join-Path $Root 'images'
foreach ($d in @($tools, $docs, $imgs)) { if (-not (Test-Path $d)) { New-Item -ItemType Directory -Path $d | Out-Null } }

# calisan islerin dosyalari: tasima
$active = @('fazG5.sh', 'faz4_G4.py')

Get-ChildItem $Root -File | ForEach-Object {
  $f = $_
  if ($active -contains $f.Name) { return }
  switch -Regex ($f.Name) {
    '\.(sh|ps1|py|bat)$'   { Move-Item -Force $f.FullName (Join-Path $tools $f.Name) }
    '\.(txt|md)$'          { Move-Item -Force $f.FullName (Join-Path $docs $f.Name) }
    '\.(img)$'             { Move-Item -Force $f.FullName (Join-Path $imgs $f.Name) }
  }
}
"--- Kok dizin ---"
Get-ChildItem $Root | Select-Object Name | Format-Table -HideTableHeaders
"--- build_tools ---"
(Get-ChildItem $tools -File).Count
"--- docs ---"
(Get-ChildItem $docs -File).Count
