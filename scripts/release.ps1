# Usage: ./scripts/release.ps1 v1.1.0 "message"
# Commits pending changes, tags the version and pushes both.
param(
    [Parameter(Mandatory)][ValidatePattern('^v\d+\.\d+\.\d+$')][string]$Version,
    [string]$Message = "release $Version"
)
# No 'Stop': in Windows PowerShell 5.1 git warnings on stderr would abort the script.
$repo = Split-Path -Parent $PSScriptRoot
Set-Location $repo

function Invoke-Git {
    git @args
    if ($LASTEXITCODE -ne 0) { throw "git $($args -join ' ') failed" }
}

if (git tag --list $Version) { throw "Tag $Version already exists." }
Invoke-Git add -A
if (git status --porcelain) { Invoke-Git commit -m $Message }
Invoke-Git tag -a $Version -m $Message
Invoke-Git push origin HEAD
Invoke-Git push origin $Version
