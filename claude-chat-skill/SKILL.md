---
name: sessionhandoff
description: Creates a clean handoff summary and resume prompt so the user can safely start a new chat without losing progress. Works in normal Claude chat and Claude Desktop — no Claude Code, no file saving, no scripts required. Trigger when the user says "create a session handoff", "make a handoff", "save my progress", "hand this off", "condense this session", "prepare a resume prompt", "I want to clear this chat", or "continue in a new chat".
---

# Session Handoff — Claude Chat Version

## What this skill does

Produces a complete, copy-pasteable session handoff and resume prompt that the
user can save before starting a new chat.

This version is designed for **normal Claude chat and Claude Desktop**. It does
not require:

- Claude Code
- Terminal commands
- Obsidian or any note-taking app
- File saving tools
- Scripts or hooks

Everything is printed directly in the chat, clearly formatted, ready to copy.

---

## What NOT to do

- Do not try to run `/clear` for the user — this is a chat interface, not
  Claude Code. Even if `/clear` is mentioned, it is not a command you can run
  here.
- Do not try to save files.
- Do not pretend to save files.
- Do not claim the handoff was saved to a file unless file tools are
  genuinely confirmed available.
- Do not skip the resume prompt — it is the most important part for the user.

---

## Step 1 — Build the handoff

Read the conversation carefully. Reconstruct the project name from context —
what has the user actually been working on? Use a short, sensible name.

Produce the handoff using this exact structure:

```
# Session Handoff — [Project Name] — [Today's Date]

## Current Project
Project name:
Project type:
Website/app/tool involved:
Main platform or tools:

## Main Goal
[Plain English: what is the user trying to achieve overall]

## Original Request
[Summarise what the user originally asked for]

## What Has Been Done
[Clear bullet list of completed work]

## Current State
- What is working now
- What is unfinished
- What the user is currently on (page, feature, file, problem)
- Any important errors or feedback

## Important Decisions Made
- Design decisions
- Technical decisions
- Business decisions
- User preferences
- Things already agreed — do not change these unless asked

## Files, Pages, Folders, URLs, or Systems Touched
[Everything relevant: files, folders, URLs, pages, plugins, templates, apps,
settings, APIs, services]

## Problems, Risks, and Warnings
[Anything that could break, anything uncertain, anything the next session
must not forget]

## Exact Next Steps
1. [Numbered, concrete, actionable]
2. ...
```

Only fill in sections where there is real information from the conversation.
Write "None noted" for sections with nothing to report. Do not invent content.

---

## Step 2 — Print the resume prompt

After the handoff, add a clear separator and then print the resume prompt:

```
---

## Resume Prompt

Copy everything above this line (the full Session Handoff block), then start
a new chat and paste this prompt at the top, followed by the handoff:

---
Here is a session handoff from my previous chat. Read it carefully, then:

1. Summarise where we are in exactly 5 bullet points.
2. Continue with the first item in the Exact Next Steps list.

Do not restart from scratch. Do not ask me to re-explain anything already
covered in the handoff.

[PASTE THE FULL SESSION HANDOFF ABOVE BELOW THIS LINE]
---
```

---

## Step 3 — Give the user clear instructions

After printing the handoff and the resume prompt, tell the user in plain
language:

> "Your session handoff is ready above. Here is what to do next:
>
> 1. Copy the full handoff block (everything from '# Session Handoff' down
>    to the end of the handoff — before the Resume Prompt).
> 2. Save it somewhere safe: paste it into Obsidian, Notion, Apple Notes,
>    Google Docs, a text file, or anywhere you keep notes.
> 3. Copy the Resume Prompt text above.
> 4. Start a new chat.
> 5. Paste the resume prompt, then paste the full handoff below it.
> 6. Claude will summarise where you are and continue from the next step."

Keep this short and friendly. The user should feel confident, not overwhelmed.

---

## Step 4 — Ask if they want to continue

After the instructions, ask once:

> "Is there anything you would like to add or correct in the handoff before
> you copy it?"

If the user says yes, update the relevant section and reprint only the
corrected part. If the user says no or says nothing, the handoff is complete.

Do not repeatedly ask for confirmation after this point.
