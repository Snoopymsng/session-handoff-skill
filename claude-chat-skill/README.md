# Session Handoff Skill — Claude Chat / Desktop Version

## What it does

This skill creates a clean handoff summary before you start a new Claude chat.

It helps you:

- Save progress without losing context
- Avoid repeating yourself in the next chat
- Start fresh with a clean session
- Pick up from exactly the right next step

## Works with

- Claude.ai (web chat)
- Claude Desktop
- Any normal Claude chat interface

No Claude Code, no file saving, no scripts, no Obsidian required.

## How to use

1. When your chat is getting long, ask:

   > "Create a session handoff for this chat."

   Or:

   > "Make a handoff summary so I can start a new chat."

2. Claude produces a complete handoff summary and a ready-to-paste resume
   prompt right in the chat.

3. Copy the handoff and save it somewhere safe:
   - Paste it into Obsidian, Notion, Apple Notes, or Google Docs
   - Paste it into a text file
   - Copy it into a new note anywhere you keep work notes

4. Start a new chat.

5. Paste the resume prompt at the top of the new chat, then paste the full
   handoff below it. Claude will summarise where you are and continue from
   the next step.

## What the handoff includes

- Project name, type, and main goal
- Original request from this session
- Everything that has been done
- Current state (what's working, what's unfinished)
- Important decisions already made
- Files, pages, and systems touched
- Problems and warnings to carry forward
- Exact numbered next steps
- A ready-to-paste resume prompt

## What it does not do

- It does not save files automatically
- It does not run any scripts
- It does not require Obsidian or any specific app
- It does not automatically clear the chat — you do that yourself when ready
- It does not work with Claude Code commands like `/clear` or `/resumehandoff`
  in a plain chat environment

## Example

See `examples/example-session-handoff.md` for a realistic example of what a
completed handoff looks like, and `examples/example-resume-prompt.md` for the
resume prompt format.

## Notes

- Copy the handoff *before* starting the new chat — once you close or clear
  the current chat, it is gone.
- You can ask Claude to correct or add anything before you copy it.
- If your project is very complex, ask Claude to include any extra context
  that is not already in the handoff.
