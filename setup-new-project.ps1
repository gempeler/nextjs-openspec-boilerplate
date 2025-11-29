# NextJS + OpenSpec Project Setup Script
# Usage: .\setup-new-project.ps1 -ProjectName "my-new-project" -ProjectPath "C:\Dev"

param(
    [Parameter(Mandatory=$true)]
    [string]$ProjectName,
    
    [Parameter(Mandatory=$false)]
    [string]$ProjectPath = ".",
    
    [Parameter(Mandatory=$false)]
    [switch]$SkipGit = $false,
    
    [Parameter(Mandatory=$false)]
    [switch]$SkipNextJS = $false
)

$ErrorActionPreference = "Stop"

# Colors for output
function Write-Success { Write-Host "✓ $args" -ForegroundColor Green }
function Write-Info { Write-Host "→ $args" -ForegroundColor Cyan }
function Write-Warning { Write-Host "⚠ $args" -ForegroundColor Yellow }
function Write-Error { Write-Host "✗ $args" -ForegroundColor Red }

Write-Host "`n🚀 NextJS + OpenSpec Project Setup`n" -ForegroundColor Magenta

# Resolve paths
$SourcePath = $PSScriptRoot
$TargetPath = Join-Path $ProjectPath $ProjectName

# Check if target exists
if (Test-Path $TargetPath) {
    Write-Error "Directory '$TargetPath' already exists!"
    exit 1
}

Write-Info "Creating project directory: $TargetPath"
New-Item -ItemType Directory -Path $TargetPath -Force | Out-Null

# Copy directory structure
Write-Info "Copying .github directory..."
Copy-Item -Path (Join-Path $SourcePath ".github") -Destination $TargetPath -Recurse -Force
Write-Success "Copied .github/"

Write-Info "Copying openspec directory..."
Copy-Item -Path (Join-Path $SourcePath "openspec") -Destination $TargetPath -Recurse -Force
Write-Success "Copied openspec/"

# Copy essential files
$FilesToCopy = @(".gitignore", "README.md")
foreach ($file in $FilesToCopy) {
    $sourcePath = Join-Path $SourcePath $file
    if (Test-Path $sourcePath) {
        Write-Info "Copying $file..."
        Copy-Item -Path $sourcePath -Destination $TargetPath -Force
        Write-Success "Copied $file"
    }
}

# Change to target directory
Set-Location $TargetPath

# Initialize Git
if (-not $SkipGit) {
    Write-Info "Initializing git repository..."
    git init
    Write-Success "Git initialized"
}

# Create Next.js app if requested
if (-not $SkipNextJS) {
    Write-Info "Do you want to create a new Next.js app? (Y/N)"
    $response = Read-Host
    if ($response -eq "Y" -or $response -eq "y") {
        Write-Info "Creating Next.js app with TypeScript, Tailwind, App Router..."
        npx create-next-app@latest . --typescript --tailwind --app --use-npm --no-src-dir --import-alias "@/*"
        Write-Success "Next.js app created"
    }
}

# Run OpenSpec init
Write-Info "Initializing OpenSpec..."
openspec init
Write-Success "OpenSpec initialized"

# Create customization checklist
$ChecklistPath = Join-Path $TargetPath "PROJECT-SETUP-CHECKLIST.md"
@"
# Project Setup Checklist

Complete these steps to customize your new project:

## 1. Project Information
- [ ] Update \`README.md\` with project description
- [ ] Update \`package.json\` name and description
- [ ] Review and customize \`.gitignore\`

## 2. OpenSpec Configuration
- [ ] Fill out \`openspec/project.md\` with:
  - Project purpose and goals
  - Tech stack details
  - Code style preferences
  - Architecture patterns
  - Testing strategy
  - Domain context

## 3. Copilot Instructions
- [ ] Review \`.github/copilot-instructions.md\`
- [ ] Update project-specific details:
  - Stack information
  - Entry layout
  - Global styling approach
  - Routing structure
  - Any project-specific constraints

## 4. Instruction Files Review
Review and customize if needed:
- [ ] \`.github/instructions/nextjs.instructions.md\`
- [ ] \`.github/instructions/OpenSpec workflow.instructions.md\`
- [ ] \`.github/instructions/Project general coding standards.instructions.md\`
- [ ] \`.github/instructions/Project documentation writing guidelines.instructions.md\`

## 5. Initial Commit
- [ ] Stage all files: \`git add .\`
- [ ] Initial commit: \`git commit -m "Initial project setup with OpenSpec boilerplate"\`
- [ ] Create remote repository on GitHub
- [ ] Add remote: \`git remote add origin <url>\`
- [ ] Push: \`git push -u origin main\`

## 6. Ready to Build!
- [ ] Fill out \`openspec/NEW-PROJECT-TEMPLATE.md\` for your MVP
- [ ] Say to Copilot: "I've filled out my new project template, please create an OpenSpec proposal"
- [ ] Review and refine the proposal
- [ ] Start implementation!

---

**Delete this file after setup is complete.**
"@ | Out-File -FilePath $ChecklistPath -Encoding UTF8

Write-Success "Created PROJECT-SETUP-CHECKLIST.md"

# Final summary
Write-Host "`n" -NoNewline
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host "  ✨ Project setup complete!`n" -ForegroundColor Green
Write-Host "  📁 Location: " -NoNewline -ForegroundColor White
Write-Host "$TargetPath`n" -ForegroundColor Cyan
Write-Host "  Next steps:" -ForegroundColor Yellow
Write-Host "    1. cd $ProjectName" -ForegroundColor Gray
Write-Host "    2. Open PROJECT-SETUP-CHECKLIST.md" -ForegroundColor Gray
Write-Host "    3. Follow the customization steps" -ForegroundColor Gray
Write-Host "    4. Fill out openspec/NEW-PROJECT-TEMPLATE.md" -ForegroundColor Gray
Write-Host "    5. Start building! 🚀`n" -ForegroundColor Gray
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host ""
