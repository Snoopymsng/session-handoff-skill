# Install Test Report

**Date tested:** 2026-07-01
**Tested by:** Claude Code automated safety pass

---

## ZIP Files Tested

| File | Size |
|------|------|
| `dist/session-handoff-claude-chat.zip` | Chat / Claude Desktop version |
| `dist/session-handoff-claude-code.zip` | Claude Code version |
| `dist/session-handoff-claude-chat-folder-format-TEST.zip` | Fallback test only — not for sale |

---

## Safety Scan Results

### Hidden and junk files

| Check | Chat ZIP | Code ZIP |
|-------|----------|----------|
| `__MACOSX/` | CLEAN | CLEAN |
| `.DS_Store` | CLEAN | CLEAN |
| `Thumbs.db` | CLEAN | CLEAN |
| `.git/` | CLEAN | CLEAN |
| `.github/` | CLEAN | CLEAN |
| `.gitignore` | CLEAN | CLEAN |
| `SELLER_NOTES.md` | CLEAN | CLEAN |
| `_zip-test/` | CLEAN | CLEAN |
| `.Zone.Identifier` | CLEAN | CLEAN |
| `.lnk` shortcuts | CLEAN | CLEAN |
| Temp files (`*.tmp`, `~$*`) | CLEAN | CLEAN |
| Hidden OS metadata | CLEAN | CLEAN |

### Structure

| Check | Chat ZIP | Code ZIP |
|-------|----------|----------|
| Zero-byte SKILL.md | NONE | NONE |
| Absolute paths | NONE | NONE |
| Symbolic links | NONE | NONE |
| Wrong casing (skill.md) | NONE | NONE |
| Nested parent folder | NONE | NONE |
| Whole repo included | NO | NO |

### Path separators (critical for macOS/Linux)

**First build:** Both ZIPs were built with Windows `Compress-Archive`, which
writes backslash separators (`sessionhandoff\SKILL.md`) inside the ZIP —
non-standard per the ZIP spec, and may cause macOS Archive Utility to treat
the backslash as part of the filename rather than a directory separator.

**Action taken:** Both ZIPs were **rebuilt using Python `zipfile` module**,
which writes correct forward-slash separators (`sessionhandoff/SKILL.md`).

| Check | Chat ZIP | Code ZIP |
|-------|----------|----------|
| Forward-slash path separators | PASS | PASS |
| Backslash separators found | NONE | NONE |

---

## SKILL.md File Count

| ZIP | SKILL.md files | Location(s) |
|-----|---------------|-------------|
| `session-handoff-claude-chat.zip` | **1** | `SKILL.md` (root) |
| `session-handoff-claude-code.zip` | **2** | `sessionhandoff/SKILL.md`, `resumehandoff/SKILL.md` |

This is correct: one skill for the chat version, two skills for the Claude
Code version.

---

## Frontmatter Validation

### Chat SKILL.md

```yaml
name: sessionhandoff
description: Creates a clean handoff summary and resume prompt so the user
  can safely start a new chat without losing progress. Works in normal Claude
  chat and Claude Desktop - no Claude Code, no file saving, no scripts
  required. ...
```

- `name` field present: YES
- `description` field present: YES
- No YAML syntax errors: YES
- Does not require Claude Code commands: CONFIRMED
- Does not pretend it can run `/clear`: CONFIRMED (explicitly warns against it)
- Does not require Obsidian: CONFIRMED
- Does not require scripts or hooks: CONFIRMED
- References to Claude Code are negative ("not required", "do not use"):
  CONFIRMED

### Code `sessionhandoff/SKILL.md`

```yaml
name: sessionhandoff
description: Creates a clean, professional handoff summary of the current
  chat/project so the user can safely clear a long context and continue
  later without losing progress. Trigger on /sessionhandoff, ...
```

- `name` field present: YES
- `description` field present: YES
- No YAML syntax errors: YES

### Code `resumehandoff/SKILL.md`

```yaml
name: resumehandoff
description: Finds the latest saved session handoff (from the sessionhandoff
  skill), reads it, summarises where the project stood, and continues from
  the next step without restarting from scratch. Trigger on /resumehandoff, ...
```

- `name` field present: YES
- `description` field present: YES
- No YAML syntax errors: YES

---

## Extraction Test

Extracted into `_zip-test/chat/` and `_zip-test/code/` after clean rebuild.

### Chat ZIP — extraction results

| Path | Result | Size |
|------|--------|------|
| `chat/SKILL.md` | PASS | 4,618 bytes |
| `chat/README.md` | PASS | 2,343 bytes |
| `chat/LICENSE.md` | PASS | 1,251 bytes |
| `chat/CHANGELOG.md` | PASS | 1,991 bytes |
| `chat/examples/example-session-handoff.md` | PASS | 3,645 bytes |
| `chat/examples/example-resume-prompt.md` | PASS | 1,723 bytes |

**Result: 6/6 PASS**

### Code ZIP — extraction results

| Path | Result | Size |
|------|--------|------|
| `code/sessionhandoff/SKILL.md` | PASS | 7,873 bytes |
| `code/sessionhandoff/README.md` | PASS | 4,108 bytes |
| `code/sessionhandoff/optional-clear-reminder-hook.md` | PASS | 3,352 bytes |
| `code/sessionhandoff/scripts/clear-reminder-hook.ps1` | PASS | 1,008 bytes |
| `code/sessionhandoff/scripts/clear-reminder-hook.sh` | PASS | 976 bytes |
| `code/resumehandoff/SKILL.md` | PASS | 3,320 bytes |

**Result: 6/6 PASS**

---

## Claude Code Install Simulation

Extracted `session-handoff-claude-code.zip` into a fake user skills folder:

```
_install-test/fake-user/.claude/skills/
```

Confirmed paths after extraction:

| Path | Result |
|------|--------|
| `sessionhandoff/SKILL.md` | PASS |
| `resumehandoff/SKILL.md` | PASS |

Full tree inside fake skills folder:

```
resumehandoff/
  SKILL.md  [3,320 bytes]
sessionhandoff/
  SKILL.md  [7,873 bytes]
  README.md  [4,108 bytes]
  optional-clear-reminder-hook.md  [3,352 bytes]
  scripts/
    clear-reminder-hook.ps1  [1,008 bytes]
    clear-reminder-hook.sh  [976 bytes]
```

**Result: PASS** — buyer can extract this ZIP directly into `~/.claude/skills/`
and get the correct structure.

---

## Fallback ZIP Created

`dist/session-handoff-claude-chat-folder-format-TEST.zip`

This is a **test-only fallback** in case Claude Desktop requires a top-level
folder inside the ZIP rather than root-level files. Its structure:

```
session-handoff/
  SKILL.md
  README.md
  LICENSE.md
  CHANGELOG.md
  examples/
    example-session-handoff.md
    example-resume-prompt.md
```

**Do not sell this ZIP unless manual Claude Desktop testing confirms the
folder-format is required.** The root-format ZIP
(`session-handoff-claude-chat.zip`) is the primary product.

---

## Issues Found and Resolved

| Issue | Severity | Resolution |
|-------|----------|------------|
| Windows backslash path separators in both ZIPs | HIGH — macOS/Linux install risk | Rebuilt both ZIPs using Python `zipfile` module with forward-slash separators |

---

## Final Recommendation

## Manual Claude Desktop Install Test

**Tested:** 2026-07-01
**Tester:** the maintainer (manual test — Claude Code cannot screenshot Claude Desktop itself)

### ZIP tested
`session-handoff-claude-chat.zip` (root-format, SKILL.md at root)

### Result: PASS

| Check | Result |
|-------|--------|
| ZIP installed in Claude Desktop without hanging | PASS |
| Skill activated correctly | PASS |
| Claude produced a structured handoff in the chat | PASS |
| Resume prompt was included | PASS |
| Copy/paste instructions were included | PASS |
| No claim that `/clear` can be run automatically | PASS |
| No Claude Code-only instructions presented as required | PASS |

The fallback folder-format ZIP (`session-handoff-claude-chat-folder-format-TEST.zip`)
was **not needed** — the root-format ZIP is the correct format for Claude Desktop.

---

## Final Recommendation

### `session-handoff-claude-chat.zip`
**SAFE TO SELL** — all automated safety checks pass AND manual Claude Desktop
install test confirmed working. Root-format ZIP (SKILL.md at root) is the
correct format.

### `session-handoff-claude-code.zip`
**SAFE TO SELL** — all safety checks pass, correct two-skill structure,
install simulation confirmed, clean frontmatter, forward-slash paths.

---

*Report generated: 2026-07-01 by automated install-proofing pass.*
*Manual Claude Desktop test completed: 2026-07-01 by the maintainer.*
