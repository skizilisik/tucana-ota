# Compares package lists: N10 (working One UI 8) vs tucana
param(
  [string]$N10 = '192.168.1.7:33551',
  [string]$Tuc = '192.168.1.9:5555',
  [string]$Out = 'D:\MiNote10\OneUI8\rebuild\missing_packages.txt'
)
$adb = 'C:\platform-tools\adb.exe'
$n = (& $adb -s $N10 shell pm list packages 2>$null) | ForEach-Object { $_.Trim() -replace '^package:', '' } | Where-Object { $_ }
$t = (& $adb -s $Tuc shell pm list packages 2>$null) | ForEach-Object { $_.Trim() -replace '^package:', '' } | Where-Object { $_ }
$missing = $n | Where-Object { $t -notcontains $_ } | Sort-Object
$extra = $t | Where-Object { $n -notcontains $_ } | Sort-Object
$lines = @()
$lines += "# N10 ($N10) vs tucana ($Tuc)"
$lines += "# N10 paket sayisi: $($n.Count), tucana: $($t.Count)"
$lines += ""
$lines += "== N10'DA VAR, TUCANA'DA YOK ($($missing.Count)) =="
$lines += $missing
$lines += ""
$lines += "== TUCANA'DA VAR, N10'DA YOK ($($extra.Count)) =="
$lines += $extra
$lines | Set-Content -Path $Out -Encoding UTF8
Write-Output "Yazildi: $Out"
Write-Output "N10: $($n.Count) paket, tucana: $($t.Count) paket, N10'da olup tucana'da olmayan: $($missing.Count)"
