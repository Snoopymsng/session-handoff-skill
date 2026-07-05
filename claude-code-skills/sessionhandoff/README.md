# Session Handoff Skill (v2.1.0)

## What it does

This skill creates a complete Session Handoff Pack (12 sections: project, goal,
status, done, still needed, exact links/slugs/paths, preferences, do-not-break,
risks, verification, next best action, copy-paste restart prompt) before you
clear a long Claude chat. Handoff modes: full (default), short, Claude prompt,
ChatGPT, developer, website, design, legal/document, memory — just ask, e.g.
"short handoff" or "website handoff". Caveman-ultra / low-credit behaviour is
built into both `/sessionhandoff` and `/resumehandoff`.

It helps users:

- Save progress
- Reduce wasted context
- Avoid repeating themselves
- Restart with a clean chat
- Continue from the exact next step

## Works with

- Claude Code with Obsidian
- Claude Code without Obsidian
- Normal Claude chat using copy and paste

## How to use in Claude Code

1. Work as normal.
2. When the chat gets long, type:

   `/sessionhandoff`

3. Let Claude create the handoff. Claude will then ask if you're ready to
   clear the chat now — see [Guided Clear Flow](#guided-clear-flow) below.
4. Type:

   `/clear`

5. In the fresh chat, type:

   `/resumehandoff`

6. Continue working.

## Guided Clear Flow

After `/sessionhandoff` saves your handoff, the skill asks if you're ready to
clear:

> "Session handoff is saved. Are you ready to clear this chat now?"

You can either:

- **Continue** — confirm you're ready, and Claude will remind you to type
  `/clear` yourself, then `/resumehandoff` in the fresh chat.
- **Cancel** — keep working in the current chat. Nothing is lost; the handoff
  has already been saved either way.

Claude never runs `/clear`, `/compact`, or a copy action for you — both
options are just conversation. You stay in control of the actual clear.

## Resume After Clear

After clearing, type:

`/resumehandoff`

Claude will find the latest handoff, load its Compact Resume State, give a
short brief (project, goal, next action, urgent warnings), and continue from
the next step — it never re-dumps the full handoff, so resuming stays cheap.

## Multiple Handoffs

If you've saved handoffs in more than one place (for example, an Obsidian
vault on one project and a local folder on another), `/resumehandoff` may find
more than one saved handoff. When that happens, it tells you plainly:

> "Multiple handoffs were found. I am using the newest one."

...and shows you the file it picked, when it was saved, and which project it
belongs to, so you always know exactly what you're resuming.

## Optional Clear Reminder Hook

If you want an extra nudge after typing `/clear`, advanced users can set up an
optional Claude Code hook that shows a reminder to run `/resumehandoff`. This
is entirely optional — see
[`optional-clear-reminder-hook.md`](optional-clear-reminder-hook.md) for setup
instructions. It never runs `/clear` or `/resumehandoff` automatically, and
the skill pack works identically whether or not you set it up.

## How to use in normal Claude chat

1. Ask Claude:

   `Create a session handoff for this chat.`

2. Copy the handoff.
3. Start a new chat.
4. Paste the resume prompt and the handoff.
5. Continue working.

## Obsidian support

If an Obsidian vault is found (a folder containing `.obsidian`), handoffs are saved
there automatically, under `Claude/Session Handoffs/` inside the vault. No setup
needed — the skill searches common locations for you.

## No Obsidian support

If Obsidian is not found, the skill saves handoffs to a local session handoff
folder instead (in your project folder, or a `Claude Session Handoffs` folder in
your home directory/Documents).

## No file access support

If files cannot be saved at all (e.g. plain Claude chat with no file tools), the
skill prints the full handoff in the chat itself so you can copy it manually before
clearing.

## Why this matters

Long chats slow down and get expensive as the context grows, and important details
can get buried or lost. This skill gives you a clean breakpoint: a professional
summary of exactly where things stand, so you can clear the chat with confidence and
pick up again — in this session or a brand new one — without missing a step.

## Notes

- `/clear` and `/compact` are always manual. This skill will never run them for you.
- Every handoff also updates `LATEST_SESSION_HANDOFF.md` in the same folder, so
  `/resumehandoff` always has one obvious file to read — no need to hunt through
  dated files.
- Dated handoff files (`YYYY-MM-DD_HH-mm_Project-Name_SESSION-HANDOFF.md`) are kept
  as a history, in case you ever want to look back further than the latest one.
