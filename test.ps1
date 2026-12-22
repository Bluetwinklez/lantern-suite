# Installs the built setup silently on a clean machine, checks the nine apps, then runs it again.
$ErrorActionPreference = 'Stop'
$setup = "$PSScriptRoot\dist\Lantern-Suite-Setup.exe"
$versions = Get-Content "$PSScriptRoot\dist\versions.json" -Raw | ConvertFrom-Json
$root = "$env:LOCALAPPDATA\Programs\Lantern"
foreach ($run in 1, 2) {
  $log = "$PSScriptRoot\build\setup-$run.log"
  $p = Start-Process $setup -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART', '/CURRENTUSER', "/LOG=`"$log`"" -Wait -PassThru
  Select-String -Path $log -Pattern 'Lantern \w+: ' | ForEach-Object Line
  if ($p.ExitCode -ne 0) { throw "run $run ended with $($p.ExitCode)" }
  $skipped = @(Select-String -Path $log -Pattern 'already installed').Count
  if ($skipped -ne $(if ($run -eq 1) { 0 } else { 9 })) { throw "run $run skipped $skipped apps" }
}
foreach ($app in 'Word', 'Grid', 'Deck', 'PDF', 'Photo', 'Vector', 'Design', 'Fig', 'Film') {
  $id = $app.ToLower()
  $out = & "$root\Lantern $app\lantern-$id-cli.exe" --version | Select-Object -First 1
  if ($out -notmatch [regex]::Escape($versions.$id)) { throw "$app reports '$out', expected $($versions.$id)" }
  Write-Output "$app ok: $out"
}
