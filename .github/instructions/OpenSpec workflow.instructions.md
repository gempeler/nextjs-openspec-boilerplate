---
applyTo: "**"
---

# OpenSpec Workflow Instructions

## Overview
This project uses OpenSpec for spec-driven development. All feature work and significant changes should go through the OpenSpec proposal workflow.

## Workflow Summary

### 1. User Fills Out Template
Choose the right template:
- **New project**: `openspec/NEW-PROJECT-TEMPLATE.md` - For creating projects from scratch
- **Feature change/addition**: `openspec/IDEA-TEMPLATE.md` - For modifying existing projects

User fills out template in their own words:
- No formal structure required - just brainstorming
- Can leave sections empty if not applicable
- Focus on what matters for their specific case

### 2. AI Creates Formal Proposal
When user says: "I've filled out my [new project/idea] template, please create an OpenSpec proposal"

**AI should:**
1. Read `openspec/IDEA-TEMPLATE.md` 
2. Ask for a change ID (kebab-case, verb-led, e.g., `add-wheel-of-fortune`)
3. Create the change structure:
   ```
   openspec/changes/[change-id]/
   ├── proposal.md       # Formal "Why, What, Impact"
   ├── tasks.md          # Implementation checklist
   ├── design.md         # Only if complex/architectural
   └── specs/
       └── [capability]/
           └── spec.md   # Delta with ADDED/MODIFIED/REMOVED requirements
   ```
4. Translate user's informal notes into:
   - Formal requirements using SHALL/MUST
   - Proper GIVEN-WHEN-THEN scenarios
   - Clear implementation tasks
5. Run `openspec validate [change-id] --strict` to verify correctness

### 3. Review and Refinement
- User reviews the generated proposal
- AI makes adjustments based on feedback
- Iterate until user approves

### 4. Implementation
When user says: "The specs look good, let's implement"

**AI should:**
1. Read all files in `openspec/changes/[change-id]/`
2. Work through tasks in `tasks.md` sequentially
3. Mark tasks as complete: `- [x]` after implementation
4. Reference the spec requirements when implementing

### 5. Archive After Deployment
When user says: "Please archive the change"

**AI should:**
1. Verify all tasks are complete
2. Run: `openspec archive [change-id] --yes`
3. Confirm specs are updated

## Key Principles

### Never Apply Changes Without Explicit Command
- NEVER implement spec changes unless user explicitly says to implement or gives `/openspec:apply` command
- The proposal is for review and alignment first
- Implementation only happens after approval

### Use Existing Project Context
When creating proposals, AI should:
- Check existing layout files (fonts, colors, components)
- Reference existing design system elements
- Use established patterns from the codebase
- Check `openspec/project.md` for project conventions
- Follow standards from `.github/instructions/` automatically

**Template vs Instructions:**
- Instructions = global rules that apply to ALL features
- Templates = specific details for THIS feature
- If user leaves template sections empty, AI uses project defaults from instructions
- User can override by specifying in template (e.g., "use different color scheme for this feature")

### Asset Handling
- User places assets in `public/` folder
- Reference with root-relative URLs: `/asset.png`
- Use `next/image` component for optimization
- User specifies assets in the idea template

### Validation Always Required
- Run `openspec validate [change-id] --strict` before requesting approval
- Fix all validation errors
- Ensure proper scenario formatting: `#### Scenario: Name`

## Spec Format Requirements

### Requirements
- Use SHALL/MUST for normative requirements
- Every requirement needs at least one scenario
- Use present tense, active voice

### Scenarios
- Format: `#### Scenario: Name` (exactly 4 hashtags)
- Use GIVEN-WHEN-THEN pattern
- Cover both success and error cases

### Delta Operations
## Important Files

### NEW-PROJECT-TEMPLATE.md
- For brand new projects
- Covers MVP features, tech stack, design from scratch
- No assumptions about existing code
- Located at: `openspec/NEW-PROJECT-TEMPLATE.md`

### IDEA-TEMPLATE.md
- For changes/additions to existing projects
- References existing UI elements and codebase
- Shows what files are affected
- Located at: `openspec/IDEA-TEMPLATE.md`

**Both templates:**
- User's brainstorming space
- Informal language welcome
- Optional sections can be left empty
### IDEA-TEMPLATE.md
- User's brainstorming space
- Informal language welcome
- Optional sections can be left empty
- Located at: `openspec/IDEA-TEMPLATE.md`

### project.md
- Project-wide conventions
- Tech stack documentation
- Architectural decisions
- Located at: `openspec/project.md`

### AGENTS.md
- Complete OpenSpec workflow guide
- CLI command reference
- Troubleshooting tips
- Located at: `openspec/AGENTS.md`

## CLI Commands

```bash
openspec list                   # View active changes
openspec list --specs           # View all capabilities
openspec show [change-id]       # Display change details
openspec validate [change-id] --strict  # Validate formatting
openspec archive [change-id] --yes      # Archive completed change
```

## Multi-Project Usage

This instruction file applies to all projects using OpenSpec. The workflow remains consistent:
1. User fills appropriate template (new project or feature change)
2. AI creates formal proposal
3. Review and refine
4. Implement after approval
5. Archive when complete

**Template Setup for New Projects:**
- Copy both `NEW-PROJECT-TEMPLATE.md` and `IDEA-TEMPLATE.md` to each project's `openspec/` directory
- Use NEW-PROJECT-TEMPLATE.md once for initial setup
- Use IDEA-TEMPLATE.md for all subsequent features/changes

## Multi-Project Usage

This instruction file applies to all projects using OpenSpec. The workflow remains consistent:
1. User fills idea template
2. AI creates formal proposal
3. Review and refine
4. Implement after approval
5. Archive when complete

The `IDEA-TEMPLATE.md` should exist in each project's `openspec/` directory.
