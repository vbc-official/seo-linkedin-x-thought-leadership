<#
.SYNOPSIS
PowerShell runner for standalone skill repository seo-linkedin-x-thought-leadership.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/seo-linkedin-x-thought-leadership'
)

$ErrorActionPreference = 'Stop'
$SkillId = '319'
$SkillSlug = 'seo-linkedin-x-thought-leadership'
$RepoUrl = 'https://github.com/vbc-official/seo-linkedin-x-thought-leadership.git'

$RequiredInputs = @(
    @{ Field = 'Raw Operator Input'; Detail = 'Voice memo, Slack note, experiment result, customer story, or strong opinion from the author.' },
    @{ Field = 'Target Audience & ICP'; Detail = 'Who should read and engage (for example, VP Engineering, RevOps leaders, ecommerce founders).' },
    @{ Field = 'Platform & Format'; Detail = 'LinkedIn text post, LinkedIn carousel/document, X single post, or X thread.' },
    @{ Field = 'Author Voice Constraints'; Detail = 'Tone preferences (analytical, dry humor, direct practitioner) and topics/phrases to avoid.' }
)
$Checklist = @(
    'Final LinkedIn post (or carousel slide copy) and adapted X post/thread version.',
    '3 hook variations for testing.',
    'Visual/screenshot attachment recommendation to boost dwell time.',
    'Anti-cliche and anti-AI phrasing audit pass.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Writing High-Signal B2B Posts on LinkedIn and X Without Cliches'
            Category = 'SEO, Content & Copywriting'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
