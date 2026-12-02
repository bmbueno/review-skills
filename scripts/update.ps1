# Pulls the latest skills. Because install.ps1 links them, nothing else to copy.
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
git -C $repo pull --ff-only
git -C $repo describe --tags --abbrev=0 2>$null
