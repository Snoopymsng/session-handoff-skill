---
name: resumehandoff
description: Finds the latest saved session handoff (from the sessionhandoff skill), reads it, summarises where the project stood, and continues from the next step without restarting from scratch. Trigger on /resumehandoff, or when the user asks to "resume", "continue where we left off", or "load the last handoff".
---

# Resume Handoff

## What this skill does

Picks up right after a `/sessionhandoff` + `/clear` cycle (or a brand new chat after
a handoff was saved). Finds the saved handoff, reads it, briefs the user in a few
bullet points, and gets straight back to work — no re-explaining the whole history,
no re-asking questions the handoff already answers.

## Step 1 — Find the latest handoff

Do not stop at the first match. Check every one of these locations for a file named
`LATEST_SESSION_HANDOFF.md`, and collect every one that actually exists:

1. `./Session Handoffs/LATEST_SESSION_HANDOFF.md` (current project folder)
2. Any Obsidian vault reachable from here — same search the `sessionhandoff` skill
   uses (look for a folder containing `.obsidian`, checking the current project
   folder and its parent, the user's home folder, `~/Documents`,
   `~/Documents/Obsidian`, `~/Obsidian`, `~/Dropbox`, `~/OneDrive`, `~/iCloudDrive`),
   then check `[Vault Root]/Claude/Session Handoffs/LATEST_SESSION_HANDOFF.md`
3. `~/Claude/Session Handoffs/LATEST_SESSION_HANDOFF.md`
4. `~/Documents/Claude Session Handoffs/LATEST_SESSION_HANDOFF.md`
5. `~/Claude Session Handoffs/LATEST_SESSION_HANDOFF.md`

Because saving prefers Obsidian but can fall back to a local folder (see the
`sessionhandoff` skill), a user who moves between machines or projects can end up
with more than one valid `LATEST_SESSION_HANDOFF.md` at once. That's expected, not
an error.

- If exactly one candidate exists, use it — no need to mention the search at all.
- If more than one candidate exists, compare their modified timestamps and pick the
  single newest one. Before summarising it, tell the user plainly and simply:

  > "Multiple handoffs were found. I am using the newest one."

  Then show, in plain language (not a technical file dump):
  - The chosen file path
  - Its saved date/time, if known (from the modified timestamp or the `# Session
    Handoff - [Project Name] - [Date Time]` heading inside the file)
  - The project name (from the same heading, or the "Project name:" line under
    `## Current Project`)

  Keep this to a few short lines — it's a heads-up, not a report.

## Step 2 — If found

1. Read the full file.
2. Summarise the project state in exactly 5 bullet points (project/goal, what's
   done, what's currently in progress, any open risks/warnings, what's next).
3. Immediately continue with the first item under "Exact Next Steps" from the
   handoff — don't wait to be told to start.
4. Do not restart from scratch, and do not re-explain history the handoff already
   covers unless the user asks for more detail.

## Step 3 — If not found

Do not guess or fabricate a project history. Tell the user plainly that no saved
handoff was found in the usual locations, and ask them to paste the handoff note
from their previous session (or the Resume Prompt block if that's what they have).
Once pasted, treat it exactly like a file that was found in Step 2.
