# Session Handoff Skill

A Claude productivity skill that helps you safely reset long chats without losing progress.

---

## The Problem

Long Claude chats get expensive, slow, and hard to manage. Important decisions and
context get buried. You end up repeating yourself every time you start a new chat.
And clearing the chat feels risky — like you might lose something important.

**Session Handoff gives you a clean break without losing your place.**

It creates a structured project summary — what you've done, what's in progress,
what decisions were made, what's next — and a ready-to-paste resume prompt so the
next chat picks up exactly where this one left off.

---

## What It Does

- Summarises the current session into a clean, structured handoff note
- Captures completed work so you don't have to re-explain it
- Captures the current state: what's working, what's unfinished, where you are
- Captures important decisions already made (design, technical, business)
- Records every file, page, tool, URL, and system touched
- Produces exact numbered next steps
- Creates a ready-to-paste resume prompt for the next chat
- Reduces wasted context — cheaper and faster fresh sessions
- Works in Claude Code and normal Claude chat / Claude Desktop

---

## Download

The install-ready ZIP files are available from the paid Gumroad download:

**[Session Handoff for Claude — Gumroad](https://snoopybooks.gumroad.com/l/session-handoff-for-claude)**

See [DOWNLOAD.md](DOWNLOAD.md) for full details on what is included.

The ZIPs are not included in this public repository. This repo contains the
documentation, source files, and install instructions.

---

## Two Versions Included

### Claude Desktop / Chat Version

Use this if you work in normal Claude.ai chat or Claude Desktop.

**Install:**

Download `session-handoff-claude-chat.zip` from the [Gumroad page](https://snoopybooks.gumroad.com/l/session-handoff-for-claude)
and upload it via your skill manager.

> **Important:** This ZIP has `SKILL.md` at the root — not inside a folder.
> This avoids the nested-folder install problem that affects many skill ZIPs.

**How to use:**

Just ask Claude in any chat:

> "Create a session handoff for this chat."

Claude produces a complete handoff and resume prompt right in the chat, ready
to copy. No file saving, no scripts, no Claude Code required.

---

### Claude Code Version

Use this if you work in Claude Code (the CLI / agent tool).

**Install:**

1. Download `session-handoff-claude-code.zip` from the [Gumroad page](https://snoopybooks.gumroad.com/l/session-handoff-for-claude)
2. Extract the ZIP
3. Copy the two folders inside into `~/.claude/skills/`
4. Confirm these paths exist:
   - `~/.claude/skills/sessionhandoff/SKILL.md`
   - `~/.claude/skills/resumehandoff/SKILL.md`
5. Restart Claude Code

**How to use:**

```
/sessionhandoff
```

Claude saves the handoff (to your Obsidian vault, a local folder, or in-chat
as a fallback), then asks if you are ready to clear.

```
/clear
```

```
/resumehandoff
```

Claude finds the latest handoff, summarises the project in 5 bullet points,
and continues from the next step.

See [INSTALL.md](INSTALL.md) for full install and troubleshooting steps.

---

## Guided Clear Flow

After `/sessionhandoff` saves the handoff, the skill asks:

> "Session handoff is saved. Are you ready to clear this chat now?"

You choose Yes or Cancel. Claude reminds you to type `/clear` yourself —
it never clears for you. You stay in control of when the chat resets.

---

## Resume After Clear

After clearing, type:

```
/resumehandoff
```

Claude finds the latest saved handoff, summarises the project in 5 bullet
points, and continues from the first item in the next steps list — without
waiting to be told to start.

---

## Multiple Handoffs

If handoffs exist in more than one location (for example, an Obsidian vault
on one project and a local folder on another), the skill picks the newest one
by timestamp and tells you clearly:

> "Multiple handoffs were found. I am using the newest one."

---

## Obsidian Support (Claude Code)

If an Obsidian vault is found, handoffs are saved there automatically under:

```
[Vault Root]/Claude/Session Handoffs/
```

No vault setup or path configuration needed — the skill searches common
locations for you (home folder, Documents, Dropbox, OneDrive, iCloudDrive).

If no vault is found, the skill saves to a local folder instead.
If no file saving is possible at all (e.g. plain Claude chat), it prints the
handoff in the chat.

---

## Optional Clear Reminder Hook

Advanced users can set up an optional Claude Code hook that shows a reminder
to type `/resumehandoff` immediately after `/clear`. See:

```
claude-code-skills/sessionhandoff/optional-clear-reminder-hook.md
```

This is entirely optional. The hook never runs `/clear` or `/resumehandoff`
for you. The skill pack works identically without it.

---

## Compatibility

| Environment | Supported |
|-------------|-----------|
| Claude.ai (web chat) | ✓ Chat version |
| Claude Desktop | ✓ Chat version |
| Claude Code (CLI) | ✓ Code version |
| Obsidian vault integration | ✓ Optional, auto-detected |
| Windows | ✓ |
| macOS | ✓ |
| Linux | ✓ |
| Copy/paste fallback (no file tools) | ✓ |

---

## What It Does NOT Do

Being honest about limitations:

- It does **not** automatically run `/clear`
- It does **not** automatically run `/compact`
- It does **not** automatically copy text to your clipboard
- It does **not** bypass Claude's permission system
- It does **not** require Obsidian
- It does **not** send your session data anywhere by itself
- It does **not** work with GPT, Gemini, or other AI tools — Claude only

---

## Quick Start

**Claude Chat:**

1. [Download from Gumroad](https://snoopybooks.gumroad.com/l/session-handoff-for-claude) and upload `session-handoff-claude-chat.zip`
2. In a long chat, ask: `"Create a session handoff."`
3. Copy the handoff and resume prompt
4. Start a new chat
5. Paste the resume prompt (and the handoff above it if needed)

**Claude Code:**

1. [Download from Gumroad](https://snoopybooks.gumroad.com/l/session-handoff-for-claude) and extract `session-handoff-claude-code.zip` into `~/.claude/skills/`
2. Restart Claude Code
3. Run `/sessionhandoff`
4. Type `/clear`
5. Run `/resumehandoff`

---

## Demo

*Screenshots coming soon.*

---

## Files in This Repository

```
README.md               This file
DOWNLOAD.md             Where to get the install-ready ZIPs
INSTALL.md              Detailed installation and troubleshooting
CHANGELOG.md            Version history
RELEASE_NOTES.md        Release notes per version
LICENSE.md              Licence terms
SECURITY.md             Security notes
claude-chat-skill/      Source files for the Claude Chat / Desktop version
  SKILL.md
  README.md
  examples/
    example-session-handoff.md
    example-resume-prompt.md
claude-code-skills/     Source files for the Claude Code version
  sessionhandoff/
    SKILL.md
    README.md
    optional-clear-reminder-hook.md
    scripts/
      clear-reminder-hook.ps1
      clear-reminder-hook.sh
  resumehandoff/
    SKILL.md
docs/
  images/               Screenshots and demo images
```
