# Changelog

All notable changes to the Session Handoff Skill are documented here.

---

## v1.0.0 — 2026-07-01

Initial release.

### Included

- **Claude Chat / Desktop version** — single SKILL.md for users who work in
  normal Claude chat or Claude Desktop. Produces a full copy/paste handoff and
  resume prompt in the chat itself, with no file writing, no scripts, and no
  Claude Code required.

- **Claude Code version** — two-skill pack (`/sessionhandoff` and
  `/resumehandoff`) for Claude Code users.

### Claude Code features in this release

- **Automatic save mode detection** — tries Obsidian first, then a local
  project folder, then prints in chat as a fallback. No manual setup needed.
- **Obsidian detection** — searches common Obsidian vault locations
  automatically (home folder, Documents, Dropbox, OneDrive, iCloudDrive).
- **Local save fallback** — saves to `./Session Handoffs/` inside the current
  project when Obsidian is not found.
- **Plain chat fallback** — prints the full handoff and resume prompt in the
  chat if no file saving is possible.
- **Guided clear flow** — after saving, the skill asks "Are you ready to clear
  this chat now?" (Yes/Cancel) instead of just telling the user what to type.
  Claude never runs `/clear` or `/compact` for you.
- **`/resumehandoff` command** — finds the latest saved handoff, summarises
  the project in 5 bullet points, and continues from the next step
  automatically.
- **Multiple handoff detection** — if handoffs exist in more than one location
  (e.g. Obsidian vault on one project, local folder on another), the skill
  picks the newest valid one by timestamp and tells the user clearly.
- **Optional clear reminder hook** — documented in
  `optional-clear-reminder-hook.md` with example scripts for Windows
  (PowerShell) and macOS/Linux (bash). Hook is purely optional; the skill pack
  works identically without it.

---

*Older versions will be listed here as updates are released.*
