<#
.SYNOPSIS
    Installs the admit-reality skill into a target AI agent workspace.

.DESCRIPTION
    Copies either the English (admit-reality) or Turkish (admit-reality-tr)
    skill into the appropriate directory for Antigravity, Codex, Claude Code,
    or Cursor.

.PARAMETER Target
    Target agent platform: antigravity, codex, claude, or cursor. Defaults to antigravity.

.PARAMETER Lang
    Skill language: en or tr. Defaults to en.

.PARAMETER ProjectPath
    Target workspace/project directory. Created if it does not already exist.

.PARAMETER Force
    Overwrite an existing installation at the target destination.

.EXAMPLE
    .\install.ps1 -Target antigravity -ProjectPath "C:\path\to\workspace"

.EXAMPLE
    .\install.ps1 -Target claude -Lang tr -ProjectPath "C:\path\to\workspace" -Force
#>

[CmdletBinding()]
param(
    [ValidateSet("antigravity", "codex", "claude", "cursor")]
    [string]$Target = "antigravity",

    [ValidateSet("en", "tr")]
    [string]$Lang = "en",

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

$TargetNorm = $Target.ToLowerInvariant()
$LangNorm = $Lang.ToLowerInvariant()
$SkillName = if ($LangNorm -eq "tr") { "admit-reality-tr" } else { "admit-reality" }

$ScriptDir = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
$SourceDir = Join-Path (Join-Path $ScriptDir "skills") $SkillName
$SourceSkillFile = Join-Path $SourceDir "SKILL.md"

if (-not (Test-Path -LiteralPath $SourceDir -PathType Container)) {
    Fail-Install "Source skill directory not found: $SourceDir"
}
if (-not (Test-Path -LiteralPath $SourceSkillFile -PathType Leaf)) {
    Fail-Install "Source SKILL.md not found: $SourceSkillFile"
}

if ([string]::IsNullOrWhiteSpace($ProjectPath)) {
    Fail-Install "ProjectPath cannot be empty or whitespace."
}
if (Test-Path -LiteralPath $ProjectPath -PathType Leaf) {
    Fail-Install "ProjectPath points to an existing file; expected a directory: $ProjectPath"
}
if (-not (Test-Path -LiteralPath $ProjectPath -PathType Container)) {
    New-Item -ItemType Directory -Path $ProjectPath -Force | Out-Null
    Write-Host "Created workspace directory: $ProjectPath"
}

$ResolvedProjectPath = (Resolve-Path -LiteralPath $ProjectPath).Path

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
        $DestFile = Join-Path $DestDir "admit-reality.mdc"
    }
    default {
        Fail-Install "Unsupported target: $Target"
    }
}

$Utf8NoBom = [System.Text.UTF8Encoding]::new($false)

if ($TargetNorm -eq "cursor") {
    if (Test-Path -LiteralPath $DestFile -PathType Container) {
        Fail-Install "Destination path is a directory, expected a file: $DestFile"
    }
    if (Test-Path -LiteralPath $DestFile -PathType Leaf) {
        if (-not $Force) {
            Fail-Install "Cursor rule already exists at '$DestFile'. Re-run with -Force to overwrite."
        }
        Write-Host "Updating existing Cursor rule (-Force): $DestFile"
    }

    $RawContent = [System.IO.File]::ReadAllText($SourceSkillFile, $Utf8NoBom)
    $Normalized = $RawContent.TrimStart([char]0xFEFF).Replace("`r`n", "`n").Replace("`r", "`n")

    if ($Normalized -notmatch "(?s)^---\n(.*?)\n---\n(.*)$") {
        Fail-Install "Invalid YAML frontmatter in source SKILL.md: $SourceSkillFile"
    }

    $Frontmatter = $Matches[1]
    $Body = $Matches[2].TrimStart("`n")

    $Description = $null
    foreach ($Line in ($Frontmatter -split "`n")) {
        if ($Line -match "^\s*description\s*:\s*(.+?)\s*$") {
            $val = $Matches[1].Trim()
            if (($val.StartsWith('"') -and $val.EndsWith('"')) -or ($val.StartsWith("'") -and $val.EndsWith("'"))) {
                if ($val.Length -ge 2) {
                    $val = $val.Substring(1, $val.Length - 2)
                }
            }
            $Description = $val
            break
        }
    }

    if ([string]::IsNullOrWhiteSpace($Description)) {
        Fail-Install "Could not extract 'description' from frontmatter in: $SourceSkillFile"
    }

    if (-not (Test-Path -LiteralPath $DestDir -PathType Container)) {
        New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
    }

    $YamlDesc = ConvertTo-YamlDoubleQuoted -Value $Description
    $MdcContent = "---`ndescription: $YamlDesc`nalwaysApply: false`n---`n`n$Body"
    if (-not $MdcContent.EndsWith("`n")) {
        $MdcContent += "`n"
    }

    [System.IO.File]::WriteAllText($DestFile, $MdcContent, $Utf8NoBom)
}
else {
    if (Test-Path -LiteralPath $DestDir -PathType Leaf) {
        Fail-Install "Destination path is an existing file, expected a directory: $DestDir"
    }
    if (Test-Path -LiteralPath $DestDir -PathType Container) {
        if (-not $Force) {
            Fail-Install "Skill is already installed at '$DestDir'. Re-run with -Force to overwrite."
        }
        Write-Host "Updating existing skill installation (-Force): $DestDir"
        Remove-Item -LiteralPath $DestDir -Recurse -Force
    }

    New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
    Copy-Item -Path (Join-Path $SourceDir "*") -Destination $DestDir -Recurse -Force

    if (-not (Test-Path -LiteralPath $DestFile -PathType Leaf)) {
        Fail-Install "Installation verification failed; missing expected file: $DestFile"
    }
}

Write-Host ""
Write-Host "Installed admit-reality skill successfully." -ForegroundColor Green
Write-Host "  Target : $TargetNorm"
Write-Host "  Lang   : $LangNorm ($SkillName)"
Write-Host "  Path   : $DestFile"
Write-Host ""
Write-Host "Example invocation:"
if ($TargetNorm -eq "cursor") {
    if ($LangNorm -eq "tr") {
        Write-Host '  Use @admit-reality in Cursor chat (Turkish) to evaluate realistic admission odds for <University> (ED/RD) given your profile and financial aid tier.'
    }
    else {
        Write-Host '  Use @admit-reality to evaluate my realistic admission odds for <University> (ED and RD) given my profile and financial aid need.'
    }
}
else {
    if ($LangNorm -eq "tr") {
        Write-Host "  `"Use the $SkillName skill (Turkish) to evaluate realistic admission odds for <University> (ED and RD) given my profile and financial aid tier.`""
    }
    else {
        Write-Host "  `"Use the $SkillName skill to evaluate my realistic admission odds for <University> (ED and RD) given my profile and need for full financial aid.`""
    }
}
