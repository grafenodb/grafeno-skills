# Copies the Grafeno skills into agents' skill folders.
#   .\install.ps1              ~\.agents\skills and ~\.claude\skills
#   .\install.ps1 -Project     .\.agents\skills and .\.claude\skills
#   .\install.ps1 -Dir DIR     DIR only
param(
    [switch]$Project,
    [string]$Dir
)
$ErrorActionPreference = "Stop"

$targets = @("$HOME\.agents\skills", "$HOME\.claude\skills")
if ($Project) { $targets = @("$PWD\.agents\skills", "$PWD\.claude\skills") }
if ($Dir) { $targets = @($Dir) }

foreach ($target in $targets) {
    New-Item -ItemType Directory -Force -Path $target | Out-Null
    foreach ($skill in Get-ChildItem -Directory (Join-Path $PSScriptRoot "skills")) {
        $destination = Join-Path $target $skill.Name
        if (Test-Path $destination) { Remove-Item -Recurse -Force $destination }
        Copy-Item -Recurse $skill.FullName $destination
    }
    Write-Output "installed in $target"
}
