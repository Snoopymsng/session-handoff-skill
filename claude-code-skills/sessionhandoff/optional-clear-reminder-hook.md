# Optional: Clear Reminder Hook

This is an **optional, advanced** add-on for the sessionhandoff / resumehandoff
skill pack. It is not required, not installed by default, and the skills work
exactly the same with or without it.

## What it does

Claude Code cannot see or react to `/clear` itself — from a skill's point of
view, the chat just... ends, and a new one begins. This hook uses Claude Code's
built-in hook system to notice that a fresh session started *because of* a
`/clear`, and shows one short reminder:

> "Session cleared. To continue from your saved handoff, type `/resumehandoff`."

That's it. It's a nudge, not automation.

## What it does NOT do

- It does **not** run `/clear` automatically. You always type that yourself.
- It does **not** run `/resumehandoff` automatically. You always type that
  yourself, after seeing the reminder.
- It does **not** change what `/sessionhandoff` or `/resumehandoff` do. Both
  skills behave identically whether or not this hook is installed.
- It is **not** required. If you don't want hooks, skip this file entirely and
  just remember to type `/resumehandoff` yourself after clearing.

## How it works

Claude Code supports a `SessionStart` hook with a `matcher` field. When you run
`/clear`, Claude Code starts a new session with `matcher: "clear"`, which is
exactly the moment we want to catch. The hook script prints a small JSON
response that Claude Code shows to you as a system message — nothing more.

## Setup (optional)

1. Pick the script for your shell:
   - Windows / PowerShell: `scripts/clear-reminder-hook.ps1`
   - macOS / Linux / Git Bash: `scripts/clear-reminder-hook.sh`
2. Add an entry to your Claude Code `settings.json` (either the user-level
   settings or a project's `.claude/settings.json`):

   **Windows (PowerShell script):**
   ```json
   {
     "hooks": {
       "SessionStart": [
         {
           "matcher": "clear",
           "hooks": [
             {
               "type": "command",
               "command": "powershell.exe -File \"C:\\Users\\YOUR-USERNAME\\.claude\\skills\\sessionhandoff\\scripts\\clear-reminder-hook.ps1\""
             }
           ]
         }
       ]
     }
   }
   ```

   **macOS / Linux (shell script):**
   ```json
   {
     "hooks": {
       "SessionStart": [
         {
           "matcher": "clear",
           "hooks": [
             {
               "type": "command",
               "command": "bash ~/.claude/skills/sessionhandoff/scripts/clear-reminder-hook.sh"
             }
           ]
         }
       ]
     }
   }
   ```

   Replace the path with wherever this skill actually lives on your machine —
   there's no fixed install location, so use your own path.

3. Save `settings.json`. No restart of Claude Code should be needed; the hook
   takes effect the next time you run `/clear`.

## Removing it

Delete the `SessionStart` / `"clear"` entry from `settings.json` (or remove the
whole `hooks` block if you added nothing else there). The sessionhandoff and
resumehandoff skills keep working normally either way.

## If you'd rather not use hooks at all

That's completely fine — this file and the two scripts next to it are the only
things involved. Ignore all three and just remember to type `/resumehandoff`
after `/clear`, the same way you'd remember to type `/clear` in the first
place.
