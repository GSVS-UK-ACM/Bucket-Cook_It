# Build identical mod payloads with client- and server-specific instructions.
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$mod = Join-Path $root 'src/BucketCookIt'
$distribution = Join-Path $root 'distribution'
$destination = Join-Path $root 'dist'
$info = Get-Content -Raw -LiteralPath (Join-Path $mod '42/mod.info')

if ($info -notmatch '(?m)^modversion=([\d.]+)\r?$') { throw 'Missing modversion in mod.info.' }
$version = $Matches[1]
if ($info -notmatch '(?m)^pzversion=(\d+\.\d+)\.\d+\r?$') { throw 'Missing target build in mod.info.' }
$build = $Matches[1]
if (-not (Test-Path -LiteralPath (Join-Path $mod '42/poster.png') -PathType Leaf)) { throw 'Missing mod poster.' }

# Build 42 looks for both its version folder and the common folder.
New-Item -ItemType Directory -Path (Join-Path $mod 'common'), $destination -Force | Out-Null
$packages = foreach ($target in 'Client', 'Server') {
    $archive = Join-Path $destination "Bucket-Cook-It-$version-B$build-$target.zip"
    $install = Join-Path $distribution ($target.ToUpperInvariant() + '-INSTALL.txt')
    $checklist = Join-Path $distribution 'TEST-CHECKLIST.txt'
    Compress-Archive -LiteralPath $mod, $install, $checklist -DestinationPath $archive -CompressionLevel Optimal -Force
    Get-FileHash -LiteralPath $archive -Algorithm SHA256
}

$packages | ForEach-Object { "$($_.Hash)  $(Split-Path -Leaf $_.Path)" } |
    Set-Content -LiteralPath (Join-Path $destination 'SHA256SUMS.txt') -Encoding ascii
$packages | Select-Object Hash, Path
