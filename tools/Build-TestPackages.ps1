# Build client and server test packs. Supply the Morning Call source checkout
# when both mods should be installed together.
[CmdletBinding()]
param([string]$MorningCallRoot)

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

if ($MorningCallRoot) {
    $morningMod = Join-Path $MorningCallRoot 'src/MorningCall'
    $morningInfo = Get-Content -Raw -LiteralPath (Join-Path $morningMod '42/mod.info')
    if ($morningInfo -notmatch '(?m)^id=MorningCall\r?$') { throw 'Expected a MorningCall mod source folder.' }
    if ($morningInfo -notmatch '(?m)^modversion=([\d.]+)\r?$') { throw 'Missing Morning Call version.' }
    $morningVersion = $Matches[1]
    if ($morningInfo -notmatch '(?m)^pzversion=(\d+\.\d+)\.\d+\r?$' -or $Matches[1] -ne $build) {
        throw 'Choose a Morning Call build that targets the same Project Zomboid version.'
    }
    $archivePrefix = "GSVS-Zomboid-B$build-Bucket$version-MorningCall$morningVersion"
    $destination = Join-Path $destination 'paired'
} else {
    $archivePrefix = "Bucket-Cook-It-$version-B$build"
}

# Build 42 looks for both its version folder and the common folder.
New-Item -ItemType Directory -Path (Join-Path $mod 'common'), $destination -Force | Out-Null
$packages = foreach ($target in 'Client', 'Server') {
    $archive = Join-Path $destination "$archivePrefix-$target.zip"
    $role = $target.ToUpperInvariant()
    $install = Join-Path $distribution ($role + '-INSTALL.txt')
    $checklist = Join-Path $distribution 'TEST-CHECKLIST.txt'
    $files = @($mod, $install, $checklist)
    if ($MorningCallRoot) {
        $morningGuide = Join-Path $MorningCallRoot "distribution/$role-TEST-INSTALL.txt"
        $files += @($morningMod, $morningGuide)
    }
    Compress-Archive -LiteralPath $files -DestinationPath $archive -CompressionLevel Optimal -Force
    Get-FileHash -LiteralPath $archive -Algorithm SHA256
}

$packages | ForEach-Object { "$($_.Hash)  $(Split-Path -Leaf $_.Path)" } |
    Set-Content -LiteralPath (Join-Path $destination 'SHA256SUMS.txt') -Encoding ascii
$packages | Select-Object Hash, Path
