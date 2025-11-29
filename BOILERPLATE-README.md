# NextJS + OpenSpec Project Boilerplate

This is a template repository for creating new Next.js projects with OpenSpec spec-driven development workflow.

## What's Included

### 📁 Structure
```
.github/
├── copilot-instructions.md          # Main AI assistant instructions
└── instructions/                     # Modular instruction files
    ├── nextjs.instructions.md
    ├── OpenSpec workflow.instructions.md
    ├── Project general coding standards.instructions.md
    └── Project documentation writing guidelines.instructions.md

openspec/
├── AGENTS.md                         # OpenSpec workflow guide
├── project.md                        # Project-specific conventions (to be filled)
├── NEW-PROJECT-TEMPLATE.md           # Template for new projects
├── IDEA-TEMPLATE.md                  # Template for feature changes
├── changes/                          # Active and archived changes
└── specs/                            # Capability specifications
```

### 🎯 Features
- **OpenSpec Integration**: Spec-driven development workflow
- **AI Assistant Instructions**: Comprehensive guidance for GitHub Copilot and other AI tools
- **Next.js Best Practices**: Built-in patterns for App Router, TypeScript, Tailwind
- **Modular Instructions**: Separate files for different concerns
- **Two Templates**: One for new projects, one for feature changes

## Quick Start

### Option 1: Use GitHub Template (Recommended)
1. Click "Use this template" button above
2. Create your new repository
3. Clone it locally
4. Run the setup script:
   ```powershell
   cd your-new-project
   npm install -g @fission-ai/openspec@latest
   openspec init
   ```
5. Follow `PROJECT-SETUP-CHECKLIST.md`

### Option 2: Use Setup Script
```powershell
.\setup-new-project.ps1 -ProjectName "my-awesome-app" -ProjectPath "C:\Dev"
```

**Script Options:**
- `-ProjectName` (required): Name of your new project
- `-ProjectPath` (optional): Where to create the project (default: current directory)
- `-SkipGit`: Don't initialize git repository
- `-SkipNextJS`: Don't prompt for Next.js app creation

## After Setup

### 1. Customize Your Project
- [ ] Update `openspec/project.md` with your project details
- [ ] Review and customize `.github/copilot-instructions.md`
- [ ] Check instruction files in `.github/instructions/`

### 2. Plan Your First Feature
- [ ] Fill out `openspec/NEW-PROJECT-TEMPLATE.md` for your MVP
- [ ] Tell your AI: "I've filled out my new project template, please create an OpenSpec proposal"
- [ ] Review the generated proposal
- [ ] Implement after approval

### 3. Build Features
- [ ] For each new feature, fill out `openspec/IDEA-TEMPLATE.md`
- [ ] Create OpenSpec proposals
- [ ] Implement and archive

## OpenSpec Workflow

1. **Plan**: Fill out template (NEW-PROJECT or IDEA)
2. **Propose**: AI creates formal OpenSpec proposal
3. **Review**: Iterate until specs are clear
4. **Build**: AI implements following the specs
5. **Archive**: Mark change as complete

### Key Commands
```bash
openspec list                        # View active changes
openspec show [change-id]            # Display change details
openspec validate [change-id] --strict  # Validate specs
openspec archive [change-id] --yes   # Archive completed change
```

## Tech Stack

- **Framework**: Next.js 16 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS 4
- **Fonts**: Geist Sans & Geist Mono
- **Spec Management**: OpenSpec

## Instructions System

This boilerplate uses a modular instruction system:

- **Main instructions**: `.github/copilot-instructions.md` - Project-specific context
- **Modular instructions**: `.github/instructions/*.instructions.md` - Reusable standards
- **OpenSpec templates**: `openspec/*.md` - Feature planning

All instructions are automatically loaded by AI assistants.

## Updating the Boilerplate

To update the boilerplate in an existing project:
1. Pull latest from template repository
2. Run `openspec update` to refresh AI instructions
3. Review changes in `.github/instructions/`

## Resources

- [OpenSpec Documentation](https://github.com/Fission-AI/OpenSpec)
- [Next.js Documentation](https://nextjs.org/docs)
- [Tailwind CSS](https://tailwindcss.com/docs)

## License

MIT

---

**Ready to build something amazing? Start by filling out `openspec/NEW-PROJECT-TEMPLATE.md`!** 🚀
