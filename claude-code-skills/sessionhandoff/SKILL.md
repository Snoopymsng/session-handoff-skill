---
name: sessionhandoff
description: Creates a complete Session Handoff Pack — a professional restart pack that lets a brand-new Claude or ChatGPT session continue the work accurately without seeing the old chat. Trigger on /sessionhandoff, or when the user says "handoff this session", "make a session handoff", "create restart prompt", "summarise this for next chat", "make a handoff for Claude/ChatGPT", "save where we are", "save progress", "I'm running out of credits", "continue this in a new session", or before running /clear or /compact on a long session.
---

# Session Handoff — v2.1.0

## Purpose

Build a **complete restart pack** for whatever this session was: website work,
design, coding, WordPress/WooCommerce, Claude skills, Canva, app-builder
projects (e.g. Base44), legal/document work, image workflows, or a long
Claude/ChatGPT session.

The one test that matters:

> **Could a new Claude or ChatGPT session continue this work accurately without
> seeing the previous conversation and without asking the user to repeat
> themselves?**

If the answer is no, the handoff is not good enough. Improve it before showing it.

This is not a summary skill. It is a continuation system. It never runs `/clear`
or `/compact` itself — clearing stays manual so the user controls when context is
actually wiped.

## Credit rules — baked in, always on

Run this skill (and tell the resume side to run) in caveman-ultra / lowest-credit
style:

- Build the pack from **what is already in this conversation's context**. Do not
  re-read files, re-scan folders, or re-open websites to "verify" things you
  already know from this session. Zero extra tool calls beyond: vault detection,
  Obsidian start, and the file saves/links.
- Chat output around the pack is terse — one-line statuses, no narration.
- The pack itself is dense: exact names, links, and facts, no filler sentences.
- Never paste chat history into the pack. Facts only.
- The whole point of the handoff→clear→resume cycle is that the fresh session
  starts with a few KB of pack instead of a bloated context. Anything that
  inflates the pack defeats the purpose.

**Privacy rule:** never write passwords, API keys, tokens, login details, payment
details, or private customer data into a handoff. Refer to them indirectly ("the
key already in the config file") if the next session must know they exist.

**Active secret scan (mandatory, before any save or print):** re-scan the drafted
pack for key/token/password-shaped strings (e.g. `sk-...`, `AKIA...`, `ghp_...`,
`Bearer ...`, `-----BEGIN ... PRIVATE KEY`, `password=`, `api_key=`), auth
headers, customer personal data, payment details, medical/customer records, and
private email content. Replace anything found with `[REDACTED]`. This is a scan
of the drafted text, not a disk scan — zero extra tool calls.

## Step 0 — Obsidian check, first, before anything else

Before drafting anything, check whether an Obsidian vault is available (a folder
containing a `.obsidian` subfolder). Search in order, stopping at the first found:

1. Current project folder (and its immediate parent)
2. User's home folder (top level only — never a deep recursive scan)
3. `~/Documents`, `~/Documents/Obsidian`, `~/Obsidian`
4. `~/Dropbox`, `~/OneDrive`, `~/iCloudDrive`

- Vault found → **Obsidian Mode**, locked in. Optionally, if the Obsidian app is
  installed and not already running, you may start it — but never fail or stall
  the skill over it; the file save never depends on the app being open.
  Save location: `[Vault Root]/Claude/Session Handoffs/` (create if needed).
- No vault, but file tools work → **Normal Mode**. First writable of:
  `./Session Handoffs/`, `~/Claude/Session Handoffs/` (if `~/Claude` exists),
  `~/Documents/Claude Session Handoffs/`, `~/Claude Session Handoffs/`.
- No file tools at all → **Chat Mode**. Print the full pack in one markdown code
  block and tell the user to copy it somewhere safe before clearing.

**Write-fail fallback chain:** if the vault save fails mid-write (permissions,
read-only, path error), fall back to Normal Mode and say so. If the local save
also fails, print the full pack in chat (Chat Mode) so nothing is lost. Never
end the skill with the pack unsaved AND unprinted.

Never ask which mode to use — detect it.

## Step 1 — Pick the handoff mode

Default is **Full handoff** (the complete 12-section pack below). If the user
asks for a variant, keep the same section numbering but focus and trim:

| Mode | Trigger | Focus |
|---|---|---|
| Full | default | Everything, all 12 sections |
| Short | "short handoff" | Goal, Status, Done, Still needed, Do-not-break + Warnings, Restart prompt — nothing else |
| Claude prompt | "handoff for Claude" | Sections 1–3 condensed; most effort into section 12, including which Claude model to use |
| ChatGPT | "handoff for ChatGPT" | Same, but the restart prompt assumes no file/tool access — everything needed must be IN the prompt text |
| Developer | "developer handoff" | Files, paths, code changes, bugs, failed approaches, test commands, repro steps |
| Website | "website handoff" | WordPress/WooCommerce/Elementor or other CMS: pages, slugs, menus, plugins, CSS blocks, cache, desktop/tablet/mobile checks |
| Design | "design handoff" | Visual direction, approved/rejected styles, layout rules, brand rules, screenshots referenced |
| Legal/document | "legal handoff", "document handoff" | Facts established, user concerns, draft status, points already discussed, what still needs written/checked. Facts vs opinion clearly separated |
| Memory | "memory handoff" | Long-term preferences and project facts worth keeping — feeds section 7 into the vault as lesson/preference notes |

Every mode, including Short, MUST end with the Copy-Paste Restart Prompt. No
exceptions, ever.

## Step 2 — Identify the project. Do not blend projects.

Users often work across several projects at once (multiple websites, apps,
clients, or codebases).

- Name the ONE project this session was actually about. If the session genuinely
  covered two, produce clearly separated sub-sections (or two packs) — never
  merge facts from different projects into one blur.
- Never import facts about a project from memory/vault into the pack unless this
  session actually used them.

## Step 3 — Build the Session Handoff Pack

In Obsidian Mode, wrap the pack in vault frontmatter first:

```yaml
---
handoff_version: 2
date: "{{YYYY-MM-DD}}"
time: "{{HH:mm}}"
project: "{{Project Name}}"
mode: "{{full | short | claude | chatgpt | developer | website | design | legal | memory}}"
status: "{{in-progress | done | blocked | waiting-approval | waiting-testing}}"
tags: [session-handoff, {{project-slug}}]
related:
  - "[[Index]]"        # plus project note, only links confirmed to exist (Step 4)
summary: "One or two sentences: what this session was about and where it left off."
---
```

**YAML safety rules:** always include `handoff_version: 2`; always quote string
values; escape internal quotes (`\"`) or drop them; no multiline YAML values —
long detail goes in the body, never the frontmatter.

Then the pack body — this exact structure, always (Modes 2/3 start here, no
frontmatter):

```markdown
# Session Handoff Pack — {{Project Name}} — {{YYYY-MM-DD HH:mm}}

## Compact Resume State
5–8 lines maximum, right at the top so /resumehandoff can brief itself without
reading the whole pack:
- Project: {{name + platform, one line}}
- Status: {{one line}}
- Next best action: {{same as section 11, one line}}
- Do not break: {{top 1–2 warnings, one line}}
- Key paths/links: {{2–3 most important, one line}}

## 1. Project / Website / Task
Project name, website URL/domain, platform (WordPress, WooCommerce, Elementor,
an app builder, Canva, Claude Desktop, ChatGPT, an ad platform, email, etc.),
relevant skill names, relevant local folders/paths, current model/tool context
if useful.

## 2. User's Main Goal
Exactly what the user is trying to achieve — specific, not vague.
Bad: "Improve the website."
Good: "Rebuild the site navigation so the Services dropdown is editable from
the CMS menu editor, keep current styling, add a new top-level nav item."

## 3. Current Status
One of: Completed / Part-completed / Paused / Waiting for testing / Waiting for
user approval / Blocked / Needs another tool-model-session — plus 2–3 lines on
what state the work is actually in.

## 4. What Has Already Been Done
Only actions that actually happened or were confirmed — files edited, pages
created, designs approved, bugs fixed, prompts sent, tests run, decisions made.
Never invent progress. If something was attempted but not confirmed working,
say so explicitly.

## 5. What Still Needs Done
- **Must do next:** ...
- **Should check:** ...
- **Optional improvements:** ...

## 6. Exact Links, Pages, Slugs, Files, Paths, and Names
Every useful specific: URLs, CMS slugs, product/category names, menu names,
skill names, folder paths, file names, design-tool links, app names, plugin
names, form IDs, CSS block/class names, product/order IDs, screenshots or
images referenced. Unknown → write "not provided". NEVER guess these.

## 7. Important User Preferences and Decisions
Everything that matters going forward: what the user liked/disliked, approved
design direction, wording preferences, layout rules, things they said not to
use, business rules, tone preferences, model preferences, "use this style
again" notes.

## 8. Do Not Change / Do Not Break
Clear warnings: areas not to touch, styling not to overwrite, content not to
remove, settings not to reset, plugins/forms that must stay working, live pages
not to break, mobile-only or desktop-only fixes that must stay scoped.
Example: "Do not rebuild the whole header. Keep the current look; only make the
menu editable via the CMS menu editor."

## 9. Known Issues, Risks, and Warnings
Cache issues, mobile/desktop differences, plugin/tool limitations, API costs,
missing access, failed approaches (so they aren't retried), anything that
looked fixed but still needs verification, anything a previous tool may have
changed accidentally.

## 10. Evidence / Verification Needed
What to check next: desktop/tablet/mobile, logged-out view, purge cache,
admin settings, links work, forms submit, product data intact, catalogue
fields, ad policy risk — whichever apply.

## 11. Next Best Action
ONE clear, immediately usable recommended action. Not ten vague steps.

## 12. Copy-Paste Restart Prompt
A ready-to-paste prompt for the next Claude or ChatGPT session containing:
project context, current status, the exact next task, what NOT to change, key
links/files/slugs, testing requirements, and which model/tool to use if
relevant. For website prompts: detailed enough that the next Claude does not
produce lazy or AI-looking layouts. If resuming in Claude Code, the prompt is
simply built around: "Run /resumehandoff, then continue with: {{next task}}."
For ChatGPT or plain Claude chat, the prompt must be self-contained (no file
access assumed).
```

Fill sections only with information actually present in the session. Empty
section → "None noted". Uncertain → say so plainly ("looked fixed on desktop,
NOT verified on mobile"). Keep the pack dense; the Full pack should still fit in
roughly 1–2 screens for a normal session.

**Hard section-length cap:** max ~8 bullets per section unless the user asks for
exhaustive detail — summarise or collapse beyond that. The cap never cuts exact
links/slugs/paths, warnings, the Compact Resume State, the Next Best Action, or
the Restart Prompt.

**Vagueness gate:** if most sections would read "None noted" or "not provided",
tell the user plainly that this session is too thin for a rich handoff — then
still produce the best possible compact pack rather than padding it.

### Website sessions — always also capture (section 7/8 material)

- Repeated cards perfectly grid-aligned; product cards with equal-height zones.
- No uneven badge / title / price / button / footer positions.
- No fake photo reviews.
- Keep pages CMS-editable where the user requested it (e.g. Elementor/WordPress).
- Native, editable menus where requested (not hard-coded markup).
- State which Claude model to use before prompts.
- Preserve approved brand styling unless a redesign was asked for.

## Quality rules — hard requirements

Must NOT: write fluffy summaries; say "we worked on the site" without specifics;
guess missing URLs/files/slugs; invent completed work; lose user preferences;
drop risks/warnings; omit the restart prompt; omit the next best action; mix up
or merge separate projects/clients/sites unless the session actually involved
more than one; hide uncertainty.

Must: be specific and practical; preserve exact names, links, slugs; separate
completed from unfinished; warn before the next assistant changes anything;
mention desktop/mobile checks and cache purge for website tasks; mention
screenshots/images/uploaded files if they mattered; record tool limitations and
failed attempts; end with a strong restart prompt.

## Self-check — run silently before showing anything

1. Would a new assistant know what project this is?
2. Would they know exactly what the user wants next?
3. Would they know what has already been done?
4. Would they know what not to touch?
5. Are all links, slugs, files, and paths included (or marked "not provided")?
6. Are user preferences included?
7. Are risks included?
8. Is there ONE clear next action?
9. Is there a copy-paste restart prompt?
10. Is anything guessed that should be marked unknown?
11. Is the Compact Resume State present at the top and consistent with sections 3/8/11?
12. Did the active secret scan run — no keys/tokens/passwords/customer data left in?

Any weak answer → fix the pack first. Do not show a failing pack.

## Step 4 — Save it and link it into the vault

Mode 1 or 2:

- Save as `YYYY-MM-DD_HH-mm_Project-Name_SESSION-HANDOFF.md`.
- **Slugify the project name for the filename:** lowercase where sensible,
  spaces → hyphens, strip/replace invalid filename characters
  (`\ / : * ? " < > |`), collapse repeated hyphens, cap the slug at ~50
  characters, fall back to `untitled-project` if nothing usable remains.
- Also write/overwrite `LATEST_SESSION_HANDOFF.md` in the same folder with the
  same FULL content (not a pointer) — `/resumehandoff` reads this file directly.

Obsidian Mode extras (all plain file edits, cheap):

1. Find an existing project note (`01-PROJECTS/`, plus glob
   `**/*{{project-slug}}*.md`). If found: append a dated line under
   `## Session Handoffs` in it, and add it to the pack's `related:` (two-way).
   If not found: don't invent one.
2. `Index.md`: add a one-line entry only if a project note exists and isn't
   listed. Otherwise leave alone.
3. Link lesson/fix notes actually used this session. No vault-wide hunting.
4. Memory-handoff mode (or if section 7 contains clearly reusable long-term
   preferences): also save those as/into the appropriate vault note per the
   user's memory rules — automatically, without asking.

Mode 3: print everything in chat instead; skip linking.

## Step 5 — Confirm, then guided clear

Reply with exactly: saved yes/no · mode used · full path · vault links made ·
one-line next step. No repetition of the pack.

Then ask: **"Session handoff is saved. Are you ready to clear this chat now?"**
Options: "Yes — I will type /clear now" / "Cancel — keep working". Use the
interactive question tool if available, plain text if not. Never run `/clear`
or `/compact` yourself, whichever they pick.

- Yes → "Type `/clear` now. After the chat clears, type `/resumehandoff` — it
  will reload the pack with a tiny fresh context and continue from the next
  step."
- Cancel → "No problem — the handoff is saved. `/clear` then `/resumehandoff`
  whenever you're ready."

## Examples

### Example A — Website handoff (abbreviated)

```markdown
# Session Handoff Pack — Example Store Navigation — 2026-07-05 16:40

## 1. Project / Website / Task
examplestore.com — WordPress + WooCommerce + Elementor. Live site, header
navigation task.

## 2. User's Main Goal
Make the Services dropdown editable via the CMS menu editor, keep the current
header styling exactly as-is, add "New Arrivals" as a top-level nav item.

## 3. Current Status
Part-completed. Menu converted to a native CMS menu named "Main Nav";
New Arrivals added. Styling verified on desktop only.

## 4. What Has Already Been Done
- Created CMS menu "Main Nav", assigned to Primary location
- Added top-level item "New Arrivals" → /product-category/new-arrivals/
- Services dropdown recreated with existing category links

## 5. What Still Needs Done
- Must do next: check mobile hamburger menu renders the new dropdown
- Should check: logged-out view; purge cache first
- Optional: match dropdown hover colour to brand colour

## 6. Exact Links, Pages, Slugs, Files, Paths, and Names
Menu: "Main Nav". Slug: /product-category/new-arrivals/. Theme: (not provided).
Cache plugin: (not provided). Header template: "Site Header".

## 7. Important User Preferences and Decisions
Keep current styling; native editable menu required; no rebuild.

## 8. Do Not Change / Do Not Break
Do not rebuild the header from scratch. Do not touch checkout settings or
product data. Logo and cart icon stay as they are.

## 9. Known Issues, Risks, and Warnings
Cache showed a stale header once already — always purge before judging.

## 10. Evidence / Verification Needed
Mobile + tablet menu, logged-out view, after cache purge.

## 11. Next Best Action
Purge the cache, then test the mobile hamburger menu shows the Services
dropdown and New Arrivals.

## 12. Copy-Paste Restart Prompt
Run /resumehandoff. Then: purge the site cache and verify the mobile hamburger
menu shows the Services dropdown and the New Arrivals top-level item. Do NOT
rebuild the header or touch checkout settings — the menu is now CMS-native
("Main Nav") and must stay that way. Check desktop, tablet, mobile, and
logged-out. Use caveman ultra / minimum tool calls.
```

### Example B — General Claude restart prompt (section 12 only)

```
You are continuing an existing task. Project: [name]. Status: part-completed —
[one line]. Already done: [2–4 bullets]. Your next task: [exact task]. Do NOT:
[protected items]. Key files/links: [list]. When done, verify: [checks].
Use Claude Sonnet for the bulk work; switch to a stronger model only if it
gets stuck. Work in caveman ultra / low-credit mode: minimal tool calls, terse
output.
```

## Final reminder

The Copy-Paste Restart Prompt (section 12) is **mandatory in every mode and
every save location**. A handoff without it is incomplete — go back and add it
before replying.
