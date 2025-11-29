# Feature Change / Addition Template

> **Instructions**: Use this template when adding features or making changes to an EXISTING project.
> For brand new projects, use `NEW-PROJECT-TEMPLATE.md` instead.
>
> Fill this out in your own words. Don't worry about formal language or structure.
> This is YOUR thinking space. Once complete, share it with your AI assistant to create a proper
> OpenSpec proposal.

---

## What do I want to build/change?
<!-- Describe in your own words what you want to achieve -->




## Why do I want this?
<!-- What problem does this solve? What opportunity does it create? -->




## Who is this for?
<!-- Who will use this feature? What's their context? -->




## What should it do? (Main features)
<!-- List the key things this feature should do. Bullet points are fine. -->

- 
- 
- 


## What should NOT happen?
<!-- Any constraints, limitations, or things you explicitly don't want? -->

- 
- 


## How should it work? (User flow)
<!-- Describe step-by-step how a user would interact with this -->

1. 
2. 
3. 


## What happens when things go wrong?
<!-- Error cases, edge cases, validation -->

- 
- 


## Technical notes (if you have any)
<!-- Any ideas about implementation, tech choices, dependencies? Optional. -->




## Existing UI/Design elements to use
<!-- Reference existing elements. AI will check project files automatically. Only specify if you want to highlight specific components. -->

**Fonts**:
<!-- Leave empty to use project defaults, or reference specific font usage -->


**Colors/Theme**:
<!-- Leave empty to use globals.css theme, or specify specific colors/variables -->


**Existing components to reuse**:
<!-- e.g., "Use the navbar from layout.tsx", "Reuse the card component from page.tsx" -->


**Layout structure**:
<!-- e.g., "Follow the grid pattern from dashboard", or leave empty -->


**Design system/patterns to follow**:
<!-- e.g., "Match the button styles from existing forms", or leave empty -->


**Note**: If you leave sections empty, the AI will automatically check your existing layout files (`app/layout.tsx`, `app/globals.css`) and follow established patterns.


## Asset files (images, icons, media)
<!-- List any PNG, SVG, images, or other assets you already have or will provide -->

**Assets I have**:
- File: `` → Put in: `public/` → Reference as: `/filename.png`
- File: `` → Put in: `public/` → Reference as: `/filename.png`

**Assets I need created**:
- 

**Notes**:
- Place all static assets in the `public/` folder
- Reference them with root-relative URLs: `/asset.png`, `/images/logo.svg`
- Use `next/image` component for optimization: `<Image src="/asset.png" alt="..." width={} height={} />`


## What files/parts of the code are affected?
<!-- Where in your codebase does this touch? Frontend? Backend? Database? -->

- 
- 


## Any existing features this relates to?
<!-- Does this modify, extend, or replace something that already exists? -->




## Dependencies or blockers
<!-- Does this need something else to be done first? Any external services? -->

- 
- 


## Success criteria
<!-- How do you know this is done and working correctly? -->

- 
- 
- 


## Questions / Uncertainties
<!-- Things you're not sure about yet -->

- 
- 


---

## Next Steps

### After filling this out, say one of these to your AI:

**To create the proposal:**
> "I've filled out my idea template, please create an OpenSpec proposal"

or simply:
> "Create an OpenSpec proposal from my idea template"

**To implement (after proposal is approved):**
> "The specs look good, let's implement"

or:
> "Please implement the change"

**To archive (after deployment):**
> "Please archive the change"

or:
> "Archive the completed change"

---

### What the AI will do:

**When creating proposal:**
1. Read this idea template
2. Ask you for a change ID (e.g., `add-wheel-of-fortune`)
3. Create the formal proposal structure
4. Generate proper requirements and scenarios
5. Create the tasks checklist
6. Set up the spec deltas in the right format
7. Validate everything with `openspec validate --strict`

**When implementing:**
1. Read all proposal files
2. Work through tasks sequentially
3. Mark tasks complete after each one
4. Reference spec requirements

**When archiving:**
1. Verify all tasks are complete
2. Run `openspec archive [change-id] --yes`
3. Confirm specs are updated
