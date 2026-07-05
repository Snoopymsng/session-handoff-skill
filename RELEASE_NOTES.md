# Release Notes

---

## v2.1.0 — 2026-07-05

Claude Code skills upgraded to the v2 Session Handoff Pack system: 12 fixed
sections with a mandatory restart prompt, 9 handoff modes, a new Compact Resume
State block for cheap resuming, handoff versioning (`handoff_version: 2`),
corrupt-handoff rescue, write-fail fallbacks, an anti-dump resume rule, and an
active secret scan before every save. See CHANGELOG.md for the full list.
The Claude Desktop/Chat version is unchanged (v1.0.0).

---

## v1.0.0 — 2026-07-01

Initial public release of the Session Handoff Skill.

---

### What is included

Two versions are included in this release:

**Claude Chat / Desktop version**

For users working in normal Claude chat (Claude.ai) or Claude Desktop.
No Claude Code, no scripts, no file saving required.

**Claude Code version**

For users working in Claude Code (the CLI tool).
Includes `/sessionhandoff` and `/resumehandoff` commands, automatic Obsidian
detection, local save fallback, guided clear flow, and an optional clear
reminder hook.

---

### Download

Install-ready ZIPs are available from the paid Gumroad download:

**https://snoopybooks.gumroad.com/l/session-handoff-for-claude**

| You use | Install this |
|---------|-------------|
| Claude.ai web chat or Claude Desktop | `session-handoff-claude-chat.zip` |
| Claude Code (CLI) | `session-handoff-claude-code.zip` |

See [INSTALL.md](INSTALL.md) for full installation instructions and
troubleshooting.

---

### Claude Chat ZIP structure

`session-handoff-claude-chat.zip` contains `SKILL.md` at the ZIP root.

This avoids the common nested-folder install problem where the ZIP contains
a folder that contains `SKILL.md` — which breaks skill upload in Claude
Desktop.

Do not re-zip the files yourself unless you confirm that `SKILL.md` is at
the root, not inside a subfolder.

---

### Claude Code ZIP structure

`session-handoff-claude-code.zip` contains two folders at the ZIP root:

- `sessionhandoff/`
- `resumehandoff/`

Extract directly into `~/.claude/skills/`. Do not extract and then copy
the parent folder — extract the ZIP so both folders land directly inside
`~/.claude/skills/`.

---

### Important reminders

**`/clear` is always manual.**
The skill never runs `/clear` or `/compact` for you. It will ask if you are
ready to clear, then tell you to type `/clear` yourself. You are always in
control of when the chat resets.

**Obsidian is optional.**
The Claude Code version will save handoffs to your Obsidian vault if it finds
one, but Obsidian is not required. If no vault is found, the skill saves to a
local folder instead. If no file saving is possible, it prints the handoff in
the chat.

**The optional hook is not active by default.**
The clear reminder hook scripts included in the Claude Code version do nothing
until you manually wire them up in `settings.json`. See
`claude-code-skills/sessionhandoff/optional-clear-reminder-hook.md` for
instructions.

---

### Full changelog

See [CHANGELOG.md](CHANGELOG.md) for a complete list of features included in
this version.
