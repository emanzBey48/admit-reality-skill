<#
.SYNOPSIS
    Installs the admit-reality v3.1 11-skill suite into a target AI agent workspace.

.DESCRIPTION
    Copies either the English 11-skill pack (admit-reality, admit-cv-auditor,
    admit-country-researcher, admit-cds-analyst, admit-admissions-officer,
    admit-opportunity-scout, admit-prestige-evaluator, admit-roadmap-architect,
    admit-reddit-scout, admit-x-scout, admit-linkedin-scout) or Turkish 11-skill
    pack (`-tr` suffix for each) into the appropriate directory for Antigravity,
    Codex, Claude Code, or Cursor.

.PARAMETER Target
    Target agent platform: antigravity, codex, claude, or cursor. Defaults to antigravity.

.PARAMETER Lang
    Skill language: en or tr. Defaults to en.

.PARAMETER Skill
    Which skill(s) to install: all, core, cv, country, cds, admissions, opportunity,
    prestige, roadmap, reddit, x, or linkedin. Defaults to all.

.PARAMETER ProjectPath
    Target workspace/project directory. Created if it does not already exist.

.PARAMETER Force
    Overwrite existing installation(s) at the target destination.

.EXAMPLE
    .\install.ps1 -Target antigravity -ProjectPath "C:\path\to\workspace"

.EXAMPLE
    .\install.ps1 -Target claude -Lang tr -Skill all -ProjectPath "C:\path\to\workspace" -Force

.EXAMPLE
    .\install.ps1 -Target cursor -Lang en -Skill linkedin -ProjectPath "C:\path\to\workspace"
#>

[CmdletBinding()]
param(
    [ValidateSet("antigravity", "codex", "claude", "cursor")]
    [string]$Target = "antigravity",

    [ValidateSet("en", "tr")]
    [string]$Lang = "en",

    [ValidateSet("all", "core", "cv", "country", "cds", "admissions", "opportunity", "prestige", "roadmap", "reddit", "x", "linkedin")]
    [string]$Skill = "all",

    [Parameter(Mandatory = $true, HelpMessage = "Path to the target project workspace directory.")]
    [ValidateNotNullOrEmpty()]
    [string]$ProjectPath,

    [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Fail-Install {
    param([string]$Message)
    [Console]::Error.WriteLine("Error: $Message")
    exit 1
}

function ConvertTo-YamlDoubleQuoted {
    param([string]$Value)
    $escaped = $Value.Replace("\", "\\").Replace('"', '\"')
    return '"' + $escaped + '"'
}

function Get-CursorMdcContent {
    param([string]$SourceSkillFile)

    $Utf8NoBom = [System.Text.UTF8Encoding]::new($false)
    $RawContent = [System.IO.File]::ReadAllText($SourceSkillFile, $Utf8NoBom)
    $Normalized = $RawContent.TrimStart([char]0xFEFF).Replace("`r`n", "`n").Replace("`r", "`n")

    if ($Normalized -notmatch "(?s)^---\n(.*?)\n---\n(.*)$") {
        Fail-Install "Invalid YAML frontmatter in source SKILL.md: $SourceSkillFile"
    }

    $FrontmatterLines = $Matches[1] -split "`n"
    $Body = $Matches[2].TrimStart("`n")

    $Description = $null
    $CollectingMultiline = $false
    $MultilineParts = [System.Collections.Generic.List[string]]::new()

    foreach ($Line in $FrontmatterLines) {
        if ($CollectingMultiline) {
            if ($Line -match "^\s+(.+?)\s*$") {
                $MultilineParts.Add($Matches[1])
                continue
            }
            else {
                $Description = ($MultilineParts -join " ").Trim()
                $CollectingMultiline = $false
                break
            }
        }

        if ($Line -match "^\s*description\s*:\s*(.*)$") {
            $val = $Matches[1].Trim()
            if ($val -in @(">", ">-", "|", "|-", "")) {
                $CollectingMultiline = $true
                continue
            }
            if (($val.StartsWith('"') -and $val.EndsWith('"')) -or ($val.StartsWith("'") -and $val.EndsWith("'"))) {
                if ($val.Length -ge 2) {
                    $val = $val.Substring(1, $val.Length - 2)
                }
            }
            $Description = $val
            break
        }
    }

    if ($CollectingMultiline -and $MultilineParts.Count -gt 0) {
        $Description = ($MultilineParts -join " ").Trim()
    }

    if ([string]::IsNullOrWhiteSpace($Description)) {
        Fail-Install "Could not extract 'description' from frontmatter in: $SourceSkillFile"
    }

    $YamlDesc = ConvertTo-YamlDoubleQuoted -Value $Description
    $MdcContent = "---`ndescription: $YamlDesc`nalwaysApply: false`n---`n`n$Body"
    if (-not $MdcContent.EndsWith("`n")) {
        $MdcContent += "`n"
    }

    return $MdcContent
}

$TargetNorm = $Target.ToLowerInvariant()
$LangNorm = $Lang.ToLowerInvariant()
$SkillNorm = $Skill.ToLowerInvariant()

if ([string]::IsNullOrWhiteSpace($ProjectPath)) {
    Fail-Install "ProjectPath cannot be empty or whitespace."
}
if (Test-Path -LiteralPath $ProjectPath -PathType Leaf) {
    Fail-Install "ProjectPath points to an existing file; expected a directory: $ProjectPath"
}

$SkillSuffix = if ($LangNorm -eq "tr") { "-tr" } else { "" }
$SkillCatalog = [ordered]@{
    "core"        = "admit-reality$SkillSuffix"
    "cv"          = "admit-cv-auditor$SkillSuffix"
    "country"     = "admit-country-researcher$SkillSuffix"
    "cds"         = "admit-cds-analyst$SkillSuffix"
    "admissions"  = "admit-admissions-officer$SkillSuffix"
    "opportunity" = "admit-opportunity-scout$SkillSuffix"
    "prestige"    = "admit-prestige-evaluator$SkillSuffix"
    "roadmap"     = "admit-roadmap-architect$SkillSuffix"
    "reddit"      = "admit-reddit-scout$SkillSuffix"
    "x"           = "admit-x-scout$SkillSuffix"
    "linkedin"    = "admit-linkedin-scout$SkillSuffix"
}

$SelectedKeys = if ($SkillNorm -eq "all") {
    @("core", "cv", "country", "cds", "admissions", "opportunity", "prestige", "roadmap", "reddit", "x", "linkedin")
}
else {
    @($SkillNorm)
}

$ScriptDir = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
$SkillsRoot = Join-Path $ScriptDir "skills"
$Utf8NoBom = [System.Text.UTF8Encoding]::new($false)

# Pre-flight validation across all selected skills before touching disk
$ProjectExists = Test-Path -LiteralPath $ProjectPath -PathType Container
$PreCheckBase = if ($ProjectExists) { (Resolve-Path -LiteralPath $ProjectPath).Path } else { $null }

$InstallPlan = [System.Collections.Generic.List[hashtable]]::new()

foreach ($Key in $SelectedKeys) {
    $SkillName = $SkillCatalog[$Key]
    $SourceDir = Join-Path $SkillsRoot $SkillName
    $SourceSkillFile = Join-Path $SourceDir "SKILL.md"

    if (-not (Test-Path -LiteralPath $SourceDir -PathType Container)) {
        Fail-Install "Source skill directory not found: $SourceDir"
    }
    if (-not (Test-Path -LiteralPath $SourceSkillFile -PathType Leaf)) {
        Fail-Install "Source SKILL.md not found: $SourceSkillFile"
    }

    $MdcContent = $null
    if ($TargetNorm -eq "cursor") {
        $MdcContent = Get-CursorMdcContent -SourceSkillFile $SourceSkillFile
    }

    if ($null -ne $PreCheckBase) {
        switch ($TargetNorm) {
            { $_ -in @("antigravity", "codex") } {
                $CheckDir = Join-Path (Join-Path (Join-Path $PreCheckBase ".agents") "skills") $SkillName
                if (Test-Path -LiteralPath $CheckDir -PathType Leaf) {
                    Fail-Install "Destination path is an existing file, expected a directory: $CheckDir"
                }
                if ((Test-Path -LiteralPath $CheckDir -PathType Container) -and (-not $Force)) {
                    Fail-Install "Skill '$SkillName' is already installed at '$CheckDir'. Re-run with -Force to overwrite."
                }
            }
            "claude" {
                $CheckDir = Join-Path (Join-Path (Join-Path $PreCheckBase ".claude") "skills") $SkillName
                if (Test-Path -LiteralPath $CheckDir -PathType Leaf) {
                    Fail-Install "Destination path is an existing file, expected a directory: $CheckDir"
                }
                if ((Test-Path -LiteralPath $CheckDir -PathType Container) -and (-not $Force)) {
                    Fail-Install "Skill '$SkillName' is already installed at '$CheckDir'. Re-run with -Force to overwrite."
                }
            }
            "cursor" {
                $CheckFile = Join-Path (Join-Path (Join-Path $PreCheckBase ".cursor") "rules") "$SkillName.mdc"
                if (Test-Path -LiteralPath $CheckFile -PathType Container) {
                    Fail-Install "Destination path is a directory, expected a file: $CheckFile"
                }
                if ((Test-Path -LiteralPath $CheckFile -PathType Leaf) -and (-not $Force)) {
                    Fail-Install "Cursor rule already exists at '$CheckFile'. Re-run with -Force to overwrite."
                }
            }
            default {
                Fail-Install "Unsupported target: $Target"
            }
        }
    }

    $InstallPlan.Add(@{
        Key             = $Key
        SkillName       = $SkillName
        SourceDir       = $SourceDir
        SourceSkillFile = $SourceSkillFile
        MdcContent      = $MdcContent
    })
}

if (-not $ProjectExists) {
    New-Item -ItemType Directory -Path $ProjectPath -Force | Out-Null
    Write-Host "Created workspace directory: $ProjectPath"
}

$ResolvedProjectPath = (Resolve-Path -LiteralPath $ProjectPath).Path
$InstalledResults = [System.Collections.Generic.List[hashtable]]::new()

foreach ($Item in $InstallPlan) {
    $SkillName = $Item.SkillName
    $SourceDir = $Item.SourceDir

    switch ($TargetNorm) {
        { $_ -in @("antigravity", "codex") } {
            $DestDir = Join-Path (Join-Path (Join-Path $ResolvedProjectPath ".agents") "skills") $SkillName
            $DestFile = Join-Path $DestDir "SKILL.md"
        }
        "claude" {
            $DestDir = Join-Path (Join-Path (Join-Path $ResolvedProjectPath ".claude") "skills") $SkillName
            $DestFile = Join-Path $DestDir "SKILL.md"
        }
        "cursor" {
            $DestDir = Join-Path (Join-Path $ResolvedProjectPath ".cursor") "rules"
            $DestFile = Join-Path $DestDir "$SkillName.mdc"
        }
        default {
            Fail-Install "Unsupported target: $Target"
        }
    }

    if ($TargetNorm -eq "cursor") {
        if (Test-Path -LiteralPath $DestFile -PathType Leaf) {
            Write-Host "Updating existing Cursor rule (-Force): $DestFile"
        }
        if (-not (Test-Path -LiteralPath $DestDir -PathType Container)) {
            New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
        }
        [System.IO.File]::WriteAllText($DestFile, $Item.MdcContent, $Utf8NoBom)
    }
    else {
        if (Test-Path -LiteralPath $DestDir -PathType Container) {
            Write-Host "Updating existing skill installation (-Force): $DestDir"
            Remove-Item -LiteralPath $DestDir -Recurse -Force
        }
        New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
        Copy-Item -Path (Join-Path $SourceDir "*") -Destination $DestDir -Recurse -Force
    }

    if (-not (Test-Path -LiteralPath $DestFile -PathType Leaf)) {
        Fail-Install "Installation verification failed; missing expected file: $DestFile"
    }

    $InstalledResults.Add(@{
        SkillName = $SkillName
        DestFile  = $DestFile
    })
}

$CoreSkillName = $SkillCatalog["core"]

Write-Host ""
Write-Host "Installed admit-reality v3.1 skill(s) successfully." -ForegroundColor Green
Write-Host "  Target : $TargetNorm"
Write-Host "  Lang   : $LangNorm"
Write-Host "  Selection : $SkillNorm ($($InstalledResults.Count) skill(s))"
foreach ($Res in $InstalledResults) {
    Write-Host "    - $($Res.SkillName) -> $($Res.DestFile)"
}
Write-Host ""
Write-Host "Example invocation:"
if ($TargetNorm -eq "cursor") {
    if ($LangNorm -eq "tr") {
        Write-Host "  Use @$CoreSkillName in Cursor chat (Turkish) to evaluate realistic admission odds across Plan A/B/C given your profile and financial aid tier."
    }
    else {
        Write-Host "  Use @$CoreSkillName to evaluate my realistic admission odds across Plan A/B/C given my profile and financial aid need."
    }
}
else {
    if ($LangNorm -eq "tr") {
        Write-Host "  `"Use the $CoreSkillName skill (Turkish) to evaluate realistic admission odds across Plan A/B/C given my profile and financial aid tier.`""
    }
    else {
        Write-Host "  `"Use the $CoreSkillName skill to evaluate my realistic admission odds across Plan A/B/C given my profile and need for full financial aid.`""
    }
}
