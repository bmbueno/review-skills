# Pulls the latest skills. Because install.ps1 links them, nothing else to copy.
$repo = Split-Path -Parent $PSScriptRoot
git -C $repo pull --ff-only
if ($LASTEXITCODE -ne 0) { throw 'git pull failed' }
git -C $repo describe --tags --abbrev=0
