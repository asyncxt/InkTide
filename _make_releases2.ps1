$ErrorActionPreference = 'Continue'
$stage = 'D:\Aurabot-Data\InkTide-release'
$repo = 'asyncxt/InkTide'

function Upload($tag, $files) {
  $paths = @()
  foreach ($n in $files) { $f = Join-Path $stage $n; if (Test-Path $f) { $paths += $f } else { Write-Host "MISSING $n" } }
  if ($paths.Count -eq 0) { return }
  Write-Host "UPLOAD $tag <- $($paths.Count) files"
  & gh release upload $tag @paths --repo $repo --clobber 2>&1 | Select-Object -Last 2
  Write-Host "DONE $tag"
}

function NewRel($tag, $title, $note, $files) {
  $paths = @()
  foreach ($n in $files) { $f = Join-Path $stage $n; if (Test-Path $f) { $paths += $f } else { Write-Host "MISSING $n" } }
  if ($paths.Count -eq 0) { return }
  Write-Host "CREATE $tag <- $($paths.Count) files"
  & gh release create $tag @paths --repo $repo --title $title --notes $note 2>&1 | Select-Object -Last 1
}

Upload 'v3.3.1' @('InkTide-3.3.1.apk','InkTide-3.3.1-fixed.apk','InkTide-3.3.1-PC.html','InkTide-3.3.1.html')
& gh release edit v3.3.1 --repo $repo --draft=false 2>&1 | Select-Object -Last 1

NewRel 'v3.4.0' 'v3.4.0' '3.4.0 APK。' @('InkTide-3.4.0.apk')
NewRel 'v3.5.0' 'v3.5.0（含 fixed 与 v2 打包）' '3.5.0 全套。' @('InkTide-3.5.0.apk','InkTide-3.5.0-fixed.apk','InkTide-3.5.0-PC.html','InkTide-3.5.0-PC-fixed.html','InkTide-3.5.0-v2-apk.zip')
NewRel 'v3.6.0-v3.6.2' 'v3.6.0 Fogport - v3.6.2 Fogport' 'Fogport 一线，含 Sandbox。' @('InkTide-3.6.0-Fogport-1.apk','InkTide-3.6.1-Sandbox.apk','InkTide-3.6.2-Fogport.apk','InkTide-3.6.2-Fogport-PC.html')
NewRel 'v3.7.0' 'v3.7.0 Fogport' '3.7.0 Fogport APK。' @('InkTide-3.7.0-Fogport.apk')
NewRel 'v3.8.0' 'v3.8.0 Fortress' '3.8.0 Fortress APK + PC。' @('InkTide-3.8.0-Fortress.apk','InkTide-3.8.0-Fortress-PC.html')
Write-Host 'ALL DONE'
