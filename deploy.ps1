param(
    [Parameter(Mandatory=$true, Position=0)]
    [ValidateSet("portable", "full")]
    [string]$Mode,

    [Parameter(Mandatory=$true, Position=1)]
    [string]$Target
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

if (-not (Test-Path $Target -PathType Container)) {
    Write-Error "Target directory '$Target' does not exist. Create it first: mkdir $Target"
    exit 1
}

# Always deploy commands
Write-Host "Deploying commands to $Target\.claude\commands\"
$commandsDir = Join-Path $Target ".claude\commands"
New-Item -ItemType Directory -Path $commandsDir -Force | Out-Null

Get-ChildItem "$ScriptDir\commands\*.md" | ForEach-Object {
    Copy-Item $_.FullName -Destination $commandsDir
}
Write-Host "  [OK] 17 custom commands installed" -ForegroundColor Green

if ($Mode -eq "full") {
    Write-Host "Deploying full configuration..."

    # CLAUDE.md
    Copy-Item "$ScriptDir\full\CLAUDE.md" -Destination "$Target\CLAUDE.md"
    Write-Host "  [OK] CLAUDE.md (content creation conventions)" -ForegroundColor Green

    # Settings
    Copy-Item "$ScriptDir\full\.claude\settings.json" -Destination "$Target\.claude\settings.json"
    Write-Host "  [OK] .claude\settings.json (permissions)" -ForegroundColor Green

    # Rules
    $rulesDir = Join-Path $Target ".claude\rules"
    New-Item -ItemType Directory -Path $rulesDir -Force | Out-Null
    Copy-Item "$ScriptDir\full\.claude\rules\content.md" -Destination "$rulesDir\content.md"
    Copy-Item "$ScriptDir\full\.claude\rules\short-form.md" -Destination "$rulesDir\short-form.md"
    Write-Host "  [OK] .claude\rules\ (content + short-form writing rules)" -ForegroundColor Green

    # Voice profile template
    $voicesDir = Join-Path $Target "voices"
    New-Item -ItemType Directory -Path $voicesDir -Force | Out-Null
    $defaultVoice = Join-Path $voicesDir "default.yaml"
    if (-not (Test-Path $defaultVoice)) {
        Copy-Item "$ScriptDir\full\templates\voice-profile.yaml" -Destination $defaultVoice
        Write-Host "  [OK] voices\default.yaml (starter voice profile)" -ForegroundColor Green
        $activeVoice = Join-Path $voicesDir ".active"
        if (-not (Test-Path $activeVoice)) {
            Set-Content -Path $activeVoice -Value "default.yaml" -Encoding ascii
            Write-Host "  [OK] voices\.active (default.yaml is the active voice)" -ForegroundColor Green
        }
    } else {
        Write-Host "  - voices\default.yaml already exists, skipping" -ForegroundColor Yellow
    }

    # References
    $refsDir = Join-Path $Target "references"
    New-Item -ItemType Directory -Path $refsDir -Force | Out-Null
    $refsReadme = Join-Path $refsDir "README.md"
    if (-not (Test-Path $refsReadme)) {
        Copy-Item "$ScriptDir\full\references\README.md" -Destination $refsReadme
        Write-Host "  [OK] references\README.md (instructions)" -ForegroundColor Green
    } else {
        Write-Host "  - references\README.md already exists, skipping" -ForegroundColor Yellow
    }

    # Templates
    $templatesDir = Join-Path $Target "templates"
    New-Item -ItemType Directory -Path $templatesDir -Force | Out-Null
    foreach ($template in @("content-brief.md", "series-plan.md")) {
        $templatePath = Join-Path $templatesDir $template
        if (-not (Test-Path $templatePath)) {
            Copy-Item "$ScriptDir\full\templates\$template" -Destination $templatePath
            Write-Host "  [OK] templates\$template" -ForegroundColor Green
        } else {
            Write-Host "  - templates\$template already exists, skipping" -ForegroundColor Yellow
        }
    }

    # Content directories
    $dirs = @(
        "content\linkedin", "content\substack", "content\medium", "content\short-form",
        "drafts", "research", "briefs", "series"
    )
    foreach ($dir in $dirs) {
        New-Item -ItemType Directory -Path (Join-Path $Target $dir) -Force | Out-Null
    }
    Write-Host "  [OK] Created directories: content/linkedin, substack, medium, short-form; drafts/ research/ briefs/ series/" -ForegroundColor Green

} elseif ($Mode -eq "portable") {
    Write-Host "Portable mode - commands only. Done."
}

Write-Host ""
Write-Host "Deployment complete. Open your project and run: claude" -ForegroundColor Cyan
Write-Host ""
Write-Host "Quick start:"
Write-Host "  /voice create        - Set up your writing voice"
Write-Host "  /ideate              - Brainstorm content ideas"
Write-Host "  /draft <topic>       - Start writing"
