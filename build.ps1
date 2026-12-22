<#
.SYNOPSIS
  Builds dist\Lantern-Suite-Setup.exe from the newest released MSI of each Lantern app.
.DESCRIPTION
  Needs the GitHub CLI (signed in) and Inno Setup 6. Every MSI is checked against the
  SHA256SUMS.txt of its release.
#>
param([Parameter(Mandatory)] [string] $Version)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$Owner = 'Bluetwinklez'
Remove-Item -Recurse -Force build, dist -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force build, dist | Out-Null

function Invoke-Gh { $out = & gh @args; if ($LASTEXITCODE -ne 0) { throw "gh $args failed" }; $out }

$defines = @("#define SuiteVersion `"$Version`"")
$versions = [ordered]@{}
$licences = @('Lantern Suite installs the apps below. Each one is a modified build of an open-source project', 'and is licensed under the MIT License or the Apache License, Version 2.0, at your option.', '')
foreach ($app in 'word', 'grid', 'deck', 'pdf', 'photo', 'vector', 'design', 'fig', 'film') {
  $repo = "$Owner/lantern-$app"
  $tag = Invoke-Gh release view -R $repo --json tagName -q .tagName
  $v = $tag.TrimStart('v')
  $dir = "build\$app"
  $name = "lantern-$app-$v-windows-x64.msi"
  Invoke-Gh release download $tag -R $repo -p $name -p SHA256SUMS.txt -D $dir | Out-Null
  $hash = (Get-FileHash "$dir\$name" -Algorithm SHA256).Hash
  $line = Get-Content "$dir\SHA256SUMS.txt" | Where-Object { $_ -match [regex]::Escape($name) }
  if (-not $line -or $line -notmatch $hash) { throw "$name does not match SHA256SUMS.txt" }
  Move-Item "$dir\$name" "build\$app.msi"

  $wxs = (Invoke-Gh api "repos/$repo/contents/packaging/windows/lantern-$app.wxs?ref=$tag" -H 'Accept: application/vnd.github.raw') -join "`n"
  if ($wxs -notmatch 'UpgradeCode="([0-9A-Fa-f-]{36})"') { throw "no UpgradeCode for $app" }
  $code = $Matches[1]
  $id = $app.Substring(0, 1).ToUpper() + $app.Substring(1)
  $defines += "#define ${id}Version `"$v`"", "#define ${id}UpgradeCode `"$code`""
  $versions[$app] = $v
  $licences += "Lantern $(if ($app -eq 'pdf') { 'PDF' } else { $id }) - https://github.com/$repo (see NOTICE there for third-party material)", ''
  $licences += Invoke-Gh api "repos/$repo/contents/LICENSE-MIT?ref=$tag" -H 'Accept: application/vnd.github.raw'
  $licences += ''
  Write-Output "$app $v ok"
}
$licences += Get-Content LICENSE-APACHE
$utf8 = New-Object System.Text.UTF8Encoding $true
[IO.File]::WriteAllLines("$PSScriptRoot\build\licenses.txt", [string[]] $licences, $utf8)
[IO.File]::WriteAllLines("$PSScriptRoot\build\versions.iss", [string[]] $defines, $utf8)

$iscc = "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe"
& $iscc /Qp suite.iss
if ($LASTEXITCODE -ne 0) { throw 'Inno Setup failed' }
$versions | ConvertTo-Json | Set-Content dist\versions.json -Encoding ascii
$sum = (Get-FileHash dist\Lantern-Suite-Setup.exe -Algorithm SHA256).Hash.ToLower()
"$sum  Lantern-Suite-Setup.exe" | Set-Content dist\SHA256SUMS.txt -Encoding ascii
Get-ChildItem dist | Format-Table Name, Length
