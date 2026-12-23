[CmdletBinding()]
param([switch]$Update)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if (-not (Test-Path -LiteralPath (Join-Path $root '.git'))) {
    throw 'Place Skills directly under the Git project root.'
}

$names = @(
    'ipm-dotnet-development',
    'ipm-systematic-debugging',
    'ipm-verification-before-completion',
    'ipm-test-driven-development',
    'ipm-code-review',
    'ipm-knowledge-management',
    'ipm-context-management'
)
$dsh = Join-Path $root '.dsh'
$destination = Join-Path $dsh 'skills'

function Assert-SafePath([string]$Path, [bool]$Directory) {
    # Get-Item -Force also detects existing reparse points; do not traverse them.
    $item = Get-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue
    if ($null -eq $item) { return }
    if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -or
        ($item.PSIsContainer -ne $Directory)) {
        throw "Unexpected path type or reparse point: $Path"
    }
}

# Preflight every destination before changing any file.
Assert-SafePath $dsh $true
Assert-SafePath $destination $true
$pending = @()
foreach ($name in $names) {
    $sourceDir = Join-Path $PSScriptRoot $name
    $targetDir = Join-Path $destination $name
    $source = Join-Path $sourceDir 'SKILL.md'
    $target = Join-Path $targetDir 'SKILL.md'
    Assert-SafePath $sourceDir $true
    Assert-SafePath $source $false
    Assert-SafePath $targetDir $true
    Assert-SafePath $target $false
    if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
        throw "Missing skill: $source"
    }
    if (Test-Path -LiteralPath $target -PathType Leaf) {
        if ((Get-FileHash -LiteralPath $source).Hash -eq (Get-FileHash -LiteralPath $target).Hash) {
            Write-Host "Already current: $name"
            continue
        }
        if (-not $Update) {
            throw "Different installed skill: $target. Review the difference, then use -Update."
        }
    }
    $pending += [pscustomobject]@{ Name = $name; Source = $source; Target = $target; Directory = $targetDir }
}

foreach ($entry in $pending) {
    New-Item -ItemType Directory -Path $entry.Directory -Force | Out-Null
    Copy-Item -LiteralPath $entry.Source -Destination $entry.Target -Force
    if ((Get-FileHash -LiteralPath $entry.Source).Hash -ne (Get-FileHash -LiteralPath $entry.Target).Hash) {
        throw "Copy verification failed: $($entry.Target)"
    }
    Write-Host "Installed: $($entry.Name)"
}
Write-Host "Verified $($names.Count) project skills in $destination"
