$stage = 'D:\Aurabot-Data\InkTide-release'
$plan = @(
  @{ tag='host-builds'; title='InkTide-Host 早期房主版 (3/6/7/10)'; note='联机房主 APK 的早期构建，作者 ReAmplus。'; items=@('InkTide-Host (3).apk','InkTide-Host (6).apk','InkTide-Host (7).apk','InkTide-Host (10).apk') },
  @{ tag='v2.0.0-v2.2.0'; title='v2.0.0 - v2.2.0'; note='2.0.0-dev 到 2.2.0-AI，含 AI 接力用的源码包。'; items=@('InkTide-2.0.0-dev.apk','InkTide-2.0.0-dev (4).apk','InkTide-2.apk','InkTide-2 (2).apk','InkTide-2 (3).apk','InkTide-2 (4).apk','InkTide-2.2.0-AI.zip') },
  @{ tag='v2.6-v2.9'; title='v2.6 - v2.9'; note='2.6、2.7、2.8、2.9 四连更。'; items=@('InkTide-2.6.apk','InkTide-2.7.apk','InkTide-2.8.apk','InkTide-2.9.apk') },
  @{ tag='v3.0.0-v3.0.2'; title='v3.0.0 - v3.0.2'; note='3.0 系列。'; items=@('InkTide-3.0.0.apk','InkTide-3.0.1.apk','InkTide-3.0.1-PC.html','InkTide-3.0.2.apk','InkTide-3.0.2-PC.html') },
  @{ tag='v3.1.0'; title='v3.1.0'; note='3.1.0 APK + PC。'; items=@('InkTide-3.1.0.apk','InkTide-3.1.0-PC.html') },
  @{ tag='v3.1.1'; title='v3.1.1（含 fixed 与 shuuten 版）'; note='3.1.1 本体、PC、fixed2 和 shuuten 版。'; items=@('InkTide-3.1.1.apk','InkTide-3.1.1-PC.html','InkTide-3.1.1-fixed2.apk','InkTide-3.1.1-shuuten.apk') },
  @{ tag='v3.3.1'; title='v3.3.1（含 fixed）'; note='3.3.1 APK、fixed APK、PC/HTML。'; items=@('InkTide-3.3.1.apk','InkTide-3.3.1-fixed.apk','InkTide-3.3.1-PC.html','InkTide-3.3.1.html') },
  @{ tag='v3.4.0'; title='v3.4.0'; note='3.4.0 APK。'; items=@('InkTide-3.4.0.apk') },
  @{ tag='v3.5.0'; title='v3.5.0（含 fixed 与 v2 打包）'; note='3.5.0 全套。'; items=@('InkTide-3.5.0.apk','InkTide-3.5.0-fixed.apk','InkTide-3.5.0-PC.html','InkTide-3.5.0-PC-fixed.html','InkTide-3.5.0-v2-apk.zip') },
  @{ tag='v3.6.0-v3.6.2'; title='v3.6.0 Fogport - v3.6.2 Fogport'; note='Fogport 一线，含 Sandbox。'; items=@('InkTide-3.6.0-Fogport-1.apk','InkTide-3.6.1-Sandbox.apk','InkTide-3.6.2-Fogport.apk','InkTide-3.6.2-Fogport-PC.html') },
  @{ tag='v3.7.0'; title='v3.7.0 Fogport'; note='3.7.0 Fogport APK。'; items=@('InkTide-3.7.0-Fogport.apk') },
  @{ tag='v3.8.0'; title='v3.8.0 Fortress'; note='3.8.0 Fortress APK + PC。'; items=@('InkTide-3.8.0-Fortress.apk','InkTide-3.8.0-Fortress-PC.html') }
)
$all = Get-ChildItem $stage -File | Where-Object { $_.Extension -in '.apk','.html','.zip' }
$used = @{}
foreach ($p in $plan) {
  $paths = @()
  foreach ($n in $p.items) {
    $f = Join-Path $stage $n
    if (Test-Path $f) { $paths += $f; $used[$n] = $true } else { Write-Host "MISSING $n" }
  }
  if ($paths.Count -eq 0) { continue }
  $args = @('release','create', $p.tag, '--repo','asyncxt/InkTide','--title',$p.title,'--notes',$p.note) + $paths
  & gh @args 2>&1 | Select-Object -Last 1
}
$left = $all | Where-Object { -not $used.ContainsKey($_.Name) }
Write-Host "UNASSIGNED: $($left.Count)"
$left | ForEach-Object { Write-Host $_.Name }
