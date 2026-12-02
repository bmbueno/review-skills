# Links each folder in skills/ into ~/.claude/skills (junctions, no admin needed).
# Existing real folders are moved to <name>.bak-<timestamp> first, never deleted.
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$target = Join-Path $env:USERPROFILE '.claude\skills'
New-Item -ItemType Directory -Force $target | Out-Null

foreach ($src in Get-ChildItem (Join-Path $repo 'skills') -Directory) {
    $link = Join-Path $target $src.Name
    $item = Get-Item $link -Force -ErrorAction SilentlyContinue
    if ($item -and $item.LinkType -eq 'Junction') {
        if ($item.Target -contains $src.FullName) { Write-Host "ok      $($src.Name)"; continue }
        $item.Delete()
    } elseif ($item) {
        $bak = "$link.bak-$(Get-Date -Format yyyyMMddHHmmss)"
        Move-Item $link $bak
        Write-Host "backup  $($src.Name) -> $bak"
    }
    New-Item -ItemType Junction -Path $link -Target $src.FullName | Out-Null
    Write-Host "linked  $($src.Name)"
}
