---
name: sessionhandoff
description: Creates a clean, professional handoff summary of the current chat/project so the user can safely clear a long context and continue later without losing progress. Trigger on /sessionhandoff, or when the user asks to "save progress", "create a handoff", "hand this off", or before they run /clear or /compact on a long session.
---

# Session Handoff

## What this skill does

Produces a structured, professional summary of the current chat/project and saves it
somewhere the user (or a future Claude session) can find it again. It never touches
the conversation itself — it does not run `/clear`, `/compact`, or copy anything to
the clipboard automatically. Those stay manual, on purpose, so the user is always in
control of when their context actually gets wiped.

This skill must work for any user, on any machine, in any project. Never assume a
specific person's folder names, project names, vault name, or file paths. Everything
below is discovered fresh, each time, from the current environment.

## Step 1 — Decide the save mode automatically

Do not ask the user which mode to use. Work through the modes in order and use the
first one that succeeds. Only fall back to asking the user if all three modes fail
unexpectedly.

### Mode 1: Obsidian Mode

Look for a folder containing a subfolder named `.obsidian` (that's how Obsidian marks
a vault root). Search, in order, stopping as soon as one is found:

1. The current project folder (and its immediate parent, in case the project is
   nested inside a vault).
2. The user's home folder (top level only, not a deep recursive scan).
3. `~/Documents`
4. `~/Documents/Obsidian`
5. `~/Obsidian`
6. `~/Dropbox`
7. `~/OneDrive`
8. `~/iCloudDrive`

Use whatever search tool fits the current OS/shell (Glob for `**/.obsidian`, or a
directory listing/`find`/`Get-ChildItem` scoped to depth 2-3 under each candidate —
do not do an unbounded recursive scan of the whole home folder, that's slow and
noisy). Stop at the first vault found.

If a vault is found, this is **Obsidian Mode**. Save handoffs to:

```
[Vault Root]/Claude/Session Handoffs/
```

Create that folder (and the `Claude` folder if needed) if it doesn't already exist.

### Mode 2: Normal Claude Code Mode

If no vault was found, check whether you can actually write files in this
environment (you're in Claude Code / an agent harness with file tools available).
If so, this is **Normal Claude Code Mode**. Try these locations in order and use the
first one you can create/write to:

1. `./Session Handoffs/` (inside the current project folder)
2. `~/Claude/Session Handoffs/` (only if a `~/Claude` folder already exists)
3. `~/Documents/Claude Session Handoffs/`
4. `~/Claude Session Handoffs/`

Create the folder if it doesn't exist.

### Mode 3: Plain Claude Chat Mode

If there's no vault and no working file-write capability (e.g. this is a plain chat
interface with no tool access), do not fail and do not apologize repeatedly. Just
print the entire handoff directly in the response inside a clean markdown code block,
and tell the user:

> "File saving was not available, so here is your copy/paste session handoff. Save
> this somewhere safe before clearing the chat."

Then include the full handoff document and the resume prompt directly in the chat.

## Step 2 — Build the handoff

Reconstruct the project name from context (ask yourself: what has the user actually
been working on this session? Use a short, sensible name — do not invent one that
implies personal/business details you weren't given). Use this exact structure:

```markdown
# Session Handoff - [Project Name] - [Date Time]

## Current Project
Project name:
Project type:
Website/app/tool involved:
Current folder/path if known:
Main platform:
Other tools being used:

## Main Goal
[Plain English: what is the user trying to achieve overall]

## Original Request
[Summarize what the user originally asked for, this session or project]

## What Has Been Done
[Clear list of completed work]

## Current State
- What is working now
- What is unfinished
- What screen/file/page/feature/problem the user is currently on
- Any important errors, screenshots, symptoms, or user feedback

## Important Decisions Made
- Design decisions
- Technical decisions
- Business decisions
- User preferences
- Things already agreed and not to be changed unless asked

## Files, Pages, Folders, URLs, or Systems Touched
[Everything known: files, folders, URLs, pages, plugins, components, templates, apps, settings, APIs, services]

## Commands or Actions Already Used
[Terminal commands, Claude Code actions, MCP actions, git actions, npm commands, file edits, browser steps, manual setup steps — whatever actually applies]

## Problems, Risks, and Warnings
[Anything that could break, anything uncertain, anything the next session must not forget]

## Exact Next Steps
1. [Numbered, concrete, actionable]
2. ...

## Resume Prompt
Read the latest session handoff and continue from there. Do not restart from
scratch. First summarise where we are in 5 bullet points, then continue with the
next step.

[If saved to a file: include the full file path here.]
[If not saved to a file: say "paste the handoff above this prompt" — or include the
full handoff text again directly above this prompt.]
```

Only fill in sections with information actually present in the conversation. If a
section genuinely has nothing to report, write "None noted" rather than inventing
content.

## Step 3 — Save it

If saving is available (Mode 1 or Mode 2):

- Save the handoff as a new file named:
  `YYYY-MM-DD_HH-mm_Project-Name_SESSION-HANDOFF.md`
  (use the real current date/time and a short slug of the project name)
- Also write/overwrite `LATEST_SESSION_HANDOFF.md` in the same folder with the exact
  same full content (not a pointer/link to the other file — the complete handoff
  must live in `LATEST_SESSION_HANDOFF.md` itself, so `/resumehandoff` never has to
  chase a reference).

If saving is not available (Mode 3), skip straight to printing everything in chat.

## Step 4 — Final response

After creating the handoff, reply with exactly this, filled in:

1. Whether it was saved successfully (yes/no)
2. Which mode was used: Obsidian Mode / Normal Claude Code Mode / Plain Claude Chat Mode
3. The save location (full path), if applicable
4. A one-line summary of the very next step

Keep this short — the detail lives in the handoff file/block, not in the chat reply.
Do not tell the user to type `/clear` in this step — that's handled in Step 5.

## Step 5 — Guided clear flow

Once the handoff is saved (or printed, in Plain Claude Chat Mode), walk the user
through the next manual step instead of just telling them what to type.

Ask:

> "Session handoff is saved. Are you ready to clear this chat now?"

with exactly two options:

1. "Yes — I will type /clear now"
2. "Cancel — keep working in this chat"

If an interactive multiple-choice/permission-style question tool is available in
this environment, use it to present these two options. If no such tool is
available (e.g. plain chat with no tool access), print the question and the two
numbered options as plain text instead — never skip straight past this step.

Never run `/clear`, `/compact`, or any copy action yourself, regardless of which
option the user picks. Both options are conversational only.

- If the user picks **Yes**, reply:

  > "Great. Type `/clear` now. After the chat clears, type `/resumehandoff` to
  > continue from the saved handoff."

- If the user picks **Cancel** (or anything else, e.g. "not yet"), reply:

  > "No problem. The handoff has still been saved. When you are ready, type
  > `/clear`, then use `/resumehandoff` in the fresh chat."

Either way, do not repeat the full handoff summary again here — the user already
saw it in Step 4.
