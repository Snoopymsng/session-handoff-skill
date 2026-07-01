# Security

## How this skill works

The Session Handoff Skill is **instruction-based**. It tells Claude how to
behave — it does not run code during normal use.

- The **Claude Chat / Desktop version** contains no scripts at all. It is a
  plain text file of instructions. It cannot run code, access files, or send
  data anywhere.

- The **Claude Code version** contains optional PowerShell and bash scripts
  (inside `sessionhandoff/scripts/`). These scripts are only activated if you
  manually wire them up as Claude Code hooks by editing your `settings.json`.
  They are **not active by default** after install. See
  `optional-clear-reminder-hook.md` for details.

## Scripts

If you choose to enable the optional hook scripts:

- **Review them before enabling.** Both scripts are short (under 30 lines) and
  do only one thing: output a JSON reminder message that Claude Code shows to
  you after `/clear`.
- They do not call any external services or URLs.
- They do not read, write, or delete files.
- They do not collect any information.

## Data and privacy

- The skill does not send your session data anywhere by itself.
- Handoffs are saved locally, either to your Obsidian vault or to a folder on
  your own machine. No third-party service is involved in saving or reading
  handoffs.
- You control where handoffs are saved and how long they are kept.

## What to keep out of handoffs

Handoff notes are plain text files saved on your machine. Treat them the same
way you would any other local document:

- Do not include API keys, passwords, or authentication tokens in handoff notes.
- Do not include private customer data, payment details, or personally
  identifiable information in handoff notes.
- Do not include confidential business information you would not want saved as
  a plain text file on your machine.

Claude is instructed by this skill to capture project context — file paths,
decisions, next steps — not sensitive credentials. However, you are responsible
for reviewing what ends up in any handoff you create.

## Reporting issues

If you believe you have found a security concern with this skill pack, please
contact the seller directly rather than posting it publicly.
