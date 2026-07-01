# Installation Guide

---

## Which version do I need?

| I use... | Install this |
|----------|-------------|
| Claude.ai (web), Claude Desktop, or any normal Claude chat | `session-handoff-claude-chat.zip` |
| Claude Code (the CLI tool) | `session-handoff-claude-code.zip` |

---

## Claude Desktop / Normal Claude Chat

### Install

1. Download `session-handoff-claude-chat.zip` from the `dist/` folder.
2. In Claude Desktop (or wherever your skill manager is), upload the ZIP file.
3. Do **not** unzip it first — upload the ZIP as-is.

### What happens

The skill is installed and ready. No further setup is needed.

### How to use it

Ask Claude in any chat:

> "Create a session handoff for this chat."

Or:

> "Make a handoff summary so I can start a new chat."

Claude will produce a complete handoff and resume prompt in the chat itself,
ready to copy.

### If the install fails

The most common cause is a **nested ZIP structure** — the ZIP file contains a
folder, and the folder contains `SKILL.md`, instead of `SKILL.md` being at the
root of the ZIP.

To check: open the ZIP file with any file explorer. If the first thing you see
is a folder (not `SKILL.md` directly), the ZIP is structured incorrectly.

The `session-handoff-claude-chat.zip` in this product is built with `SKILL.md`
at the root. If you re-zip the files yourself, make sure to zip the **contents**
of the folder, not the folder itself.

---

## Claude Code

### Requirements

- Claude Code installed and working
- The skill folder must be at the correct location for skills to auto-load

### Install

1. Download `session-handoff-claude-code.zip` from the `dist/` folder.
2. Extract the ZIP.
3. You will see two folders inside: `sessionhandoff/` and `resumehandoff/`
4. Move (or copy) both folders into your Claude Code skills directory:

   **Windows:**
   ```
   C:\Users\YOUR-USERNAME\.claude\skills\
   ```

   **macOS / Linux:**
   ```
   ~/.claude/skills/
   ```

5. After moving, confirm these paths exist:
   - `~/.claude/skills/sessionhandoff/SKILL.md`
   - `~/.claude/skills/resumehandoff/SKILL.md`

6. Restart Claude Code (close and reopen, or start a new session).

### How to use it

In any Claude Code session:

```
/sessionhandoff
```

Claude creates a handoff and asks if you're ready to clear. Then:

```
/clear
```

In the fresh session:

```
/resumehandoff
```

Claude finds the saved handoff, summarises the project in 5 bullet points, and
continues from the next step.

### Optional: Clear reminder hook

The skill pack includes an optional hook that shows a reminder after `/clear`.
See `claude-code-skills/sessionhandoff/optional-clear-reminder-hook.md` for
setup instructions. This is entirely optional.

---

## Troubleshooting

### The skill does not appear / the command does not work

- Make sure both `sessionhandoff/` and `resumehandoff/` folders are in your
  skills directory (not inside a subfolder of skills).
- Make sure `SKILL.md` exists inside each folder.
- Restart Claude Code after install.
- Check there is no typo in the folder names — they must be exactly
  `sessionhandoff` and `resumehandoff` (all lowercase, no spaces, no hyphens).

### The ZIP had one folder too many

If you extracted the ZIP and saw a single parent folder (e.g. `session-handoff-
claude-code/`) containing `sessionhandoff/` and `resumehandoff/`, you need to
go inside that parent folder and copy the two skill folders from there — not
the parent folder itself.

Correct structure after install:

```
~/.claude/skills/
  sessionhandoff/
    SKILL.md
    README.md
    ...
  resumehandoff/
    SKILL.md
```

Wrong structure after install:

```
~/.claude/skills/
  session-handoff-claude-code/     ← this extra level breaks it
    sessionhandoff/
      SKILL.md
```

### I installed the chat ZIP into Claude Code by mistake

The chat ZIP contains a single `SKILL.md` without the correct skill name
metadata for Claude Code's `/sessionhandoff` command. Remove it from the skills
folder and install the Claude Code ZIP instead.

### I installed the Claude Code ZIP into Claude Desktop / chat

The Claude Code ZIP contains two folders, not a single root-level `SKILL.md`.
Claude Desktop will not be able to use it correctly. Install the chat ZIP
instead.

### Claude does not automatically run `/clear`

This is by design. The skill asks if you are ready to clear, but you must type
`/clear` yourself. The skill will never run `/clear` or `/compact` for you.

### `/resumehandoff` says no handoff was found

- Check that `/sessionhandoff` actually completed and saved a file.
- The saved file should be at
  `~/.claude/skills/sessionhandoff/` or in your Obsidian vault under
  `Claude/Session Handoffs/LATEST_SESSION_HANDOFF.md`.
- If all else fails, paste the handoff text from your previous chat directly
  into the new chat, followed by the resume prompt.
