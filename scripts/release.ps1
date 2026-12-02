# Usage: ./scripts/release.ps1 v1.1.0 "message"
# Commits pending changes, tags the version and pushes both.
param(
    [Parameter(Mandatory)][ValidatePattern('^v\d+\.\d+\.\d+$')][string]$Version,
    [string]$Message = "release $Version"
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
Set-Location $repo

if (git tag --list $Version) { throw "Tag $Version already exists." }
git add -A
if (git status --porcelain) { git commit -m $Message }
git tag -a $Version -m $Message
git push origin HEAD
git push origin $Version
