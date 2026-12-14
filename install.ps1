<#
.SYNOPSIS
    Install or uninstall intern-feature-guide Skill across all major AI coding agents.
.DESCRIPTION
    Windows PowerShell 5.1 compatible installer that copies SKILL.md, references/,
    and templates/ into universal (.agents/skills) or agent-specific skill directories.
#>
param(
    [ValidateSet(
        "auto", "universal", "antigravity", "claude", "codex",
        "cursor", "windsurf", "copilot", "gemini", "trae",
        "opencode", "cline", "roo", "all"
    )]
    [string]$Target = "auto",

    [ValidateSet("global", "project")]
    [string]$Scope = "global",

    [string]$ProjectPath = (Get-Location).Path,

    [switch]$Uninstall,

    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$SkillName = "intern-feature-guide"
$SourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ItemsToCopy = @("SKILL.md", "references", "templates")

$GlobalMap = [ordered]@{
    antigravity = (Join-Path $HOME ".gemini\config")
    claude      = (Join-Path $HOME ".claude")
    codex       = (Join-Path $HOME ".codex")
    cursor      = (Join-Path $HOME ".cursor")
    windsurf    = (Join-Path $HOME ".windsurf")
    copilot     = (Join-Path $HOME ".copilot")
    gemini      = (Join-Path $HOME ".gemini")
    trae        = (Join-Path $HOME ".trae")
    opencode    = (Join-Path $HOME ".opencode")
    cline       = (Join-Path $HOME ".cline")
    roo         = (Join-Path $HOME ".roo")
    universal   = (Join-Path $HOME ".agents")
}

$ProjectRelMap = [ordered]@{
    universal   = ".agents"
    antigravity = ".agents"
    codex       = ".agents"
    claude      = ".claude"
    cursor      = ".cursor"
    windsurf    = ".windsurf"
    copilot     = ".github"
    gemini      = ".gemini"
    trae        = ".trae"
    opencode    = ".opencode"
    cline       = ".cline"
    roo         = ".roo"
}

function Get-SkillDest {
    param([string]$RootDir)
    return (Join-Path (Join-Path $RootDir "skills") $SkillName)
}

function Get-TargetPaths {
    param([string]$TargetName, [string]$InstallScope, [string]$RepoRoot)

    $paths = New-Object System.Collections.Generic.List[string]

    if ($InstallScope -eq "global") {
        if ($TargetName -eq "auto") {
            foreach ($key in $GlobalMap.Keys) {
                if ($key -eq "universal") { continue }
                $agentRoot = $GlobalMap[$key]
                if (Test-Path $agentRoot) {
                    $paths.Add((Get-SkillDest $agentRoot))
                }
            }
            if ($paths.Count -eq 0 -or (Test-Path $GlobalMap["universal"])) {
                $paths.Add((Get-SkillDest $GlobalMap["universal"]))
            }
        }
        elseif ($TargetName -eq "all") {
            foreach ($key in $GlobalMap.Keys) {
                $paths.Add((Get-SkillDest $GlobalMap[$key]))
            }
        }
        else {
            $paths.Add((Get-SkillDest $GlobalMap[$TargetName]))
        }
    }
    else {
        if ($TargetName -eq "auto") {
            $paths.Add((Get-SkillDest (Join-Path $RepoRoot ".agents")))
            if (Test-Path (Join-Path $RepoRoot ".claude")) {
                $paths.Add((Get-SkillDest (Join-Path $RepoRoot ".claude")))
            }
        }
        elseif ($TargetName -eq "all") {
            foreach ($key in $ProjectRelMap.Keys) {
                $paths.Add((Get-SkillDest (Join-Path $RepoRoot $ProjectRelMap[$key])))
            }
        }
        else {
            $paths.Add((Get-SkillDest (Join-Path $RepoRoot $ProjectRelMap[$TargetName])))
        }
    }

    return @($paths | Select-Object -Unique)
}

$TargetDirs = @(Get-TargetPaths -TargetName $Target -InstallScope $Scope -RepoRoot $ProjectPath)

foreach ($DestDir in $TargetDirs) {
    if ($Uninstall) {
        if ($DryRun) {
            Write-Host "[DryRun] Would remove directory: $DestDir"
        }
        elseif (Test-Path $DestDir) {
            Remove-Item -Path $DestDir -Recurse -Force
            Write-Host "[OK] Uninstalled from: $DestDir"
        }
        else {
            Write-Host "[Skip] Not found: $DestDir"
        }
        continue
    }

    if ($DryRun) {
        Write-Host "[DryRun] Would install $SkillName to: $DestDir"
        foreach ($item in $ItemsToCopy) {
            $srcItem = Join-Path $SourceDir $item
            if (Test-Path $srcItem) {
                Write-Host "  - Copy $srcItem -> $(Join-Path $DestDir $item)"
            }
        }
        continue
    }

    if (Test-Path $DestDir) {
        Remove-Item -Path $DestDir -Recurse -Force
    }
    New-Item -ItemType Directory -Path $DestDir -Force | Out-Null

    foreach ($item in $ItemsToCopy) {
        $srcItem = Join-Path $SourceDir $item
        if (-not (Test-Path $srcItem)) {
            throw "Missing required skill asset: $srcItem"
        }
        Copy-Item -Path $srcItem -Destination $DestDir -Recurse -Force
    }

    Write-Host "[OK] Installed $SkillName to: $DestDir"
}
