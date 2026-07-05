---
name: resumehandoff
description: Finds the latest saved session handoff (from the sessionhandoff skill), reads it, follows its links into related vault notes, summarises where the project stood, and continues from the next step without restarting from scratch. Trigger on /resumehandoff, or when the user asks to "resume", "continue where we left off", or "load the last handoff".
---

# Resume Handoff — v2.1.0

> Install this file as `resumehandoff/SKILL.md` (its own skill folder) alongside
> the `sessionhandoff` skill. See SETUP.md.

## What this skill does

Picks up right after a `/sessionhandoff` + `/clear` cycle (or a brand new chat
after a handoff was saved). Finds the saved handoff, reads it, and — when it was
saved into an Obsidian vault — follows its wikilinks into the project note and
any related lessons/fixes it points to, so you get the vault's connected
context, not just one isolated file. Then it briefs the user in a few bullet
points and gets straight back to work — no re-explaining the whole history, no
re-asking questions the handoff (or its linked notes) already answer.

## Credit rules — baked in, always on

The whole point of the handoff→clear→resume cycle is a tiny fresh context. Run
in caveman-ultra / lowest-credit style:

- Read the handoff file, plus at most 3–5 linked vault notes. Nothing else — no
  folder scans, no re-reading project files "to get oriented", no re-opening
  websites. The handoff pack IS the orientation.
- Terse output: the short brief (max 5 lines), then straight into the work.
- Read the handoff file once; never re-read it "to check" mid-task.
- Never claim the context was cleared unless it actually was — resuming does
  not clear anything.
- Trust the pack's "What Has Already Been Done" — do not re-verify completed
  work unless the pack's own Verification section says to.
- Obey the pack's "Do Not Change / Do Not Break" section from the very first
  action.

## Obsidian app note (optional, read this once)

Reading the handoff file, parsing its frontmatter, and following `[[wikilinks]]`
to other notes are all plain file reads (Read/Glob/Grep) and never strictly need
Obsidian running. If the user likes Obsidian visibly open during vault work, you
may start the app once a vault-based candidate is chosen — but never fail or
stall the skill if the app isn't installed; it's a nice-to-have, not a
requirement. Skip this entirely if the chosen handoff came from a non-vault
location (Normal Mode / Plain Chat Mode) — there's no vault involved.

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
  single newest one **by default**. But if the user named a specific project when
  triggering this skill (e.g. "/resumehandoff for Project X") and it doesn't match
  the newest candidate's `project:` frontmatter (or its heading, in plain-markdown
  handoffs), prefer a matching one instead if you can find it — check the dated
  handoff files in that vault's `Session Handoffs/` folder (not just `LATEST`, since
  `LATEST` only ever holds the single most recent save across all projects) for one
  whose `project:` field matches, and use the newest of those.
- Either way, before summarising, tell the user plainly and simply if more than one
  candidate existed:

  > "Multiple handoffs were found. I am using the newest one." (or, if you matched
  > by project: "...the newest one for {{project}}.")

  Then show, in plain language (not a technical file dump):
  - The chosen file path
  - Its saved date/time (from the `date`/`time` frontmatter if present, otherwise
    the modified timestamp or the `# Session Handoff - [Project Name] - [Date
    Time]` heading inside the file)
  - The project name (from `project:` frontmatter, or the same heading, or the
    "Project name:" line under `## Current Project`)

  Keep this to a few short lines — it's a heads-up, not a report.

## Step 2 — If found

1. Read the file **once**. If it starts with a `## Compact Resume State` block
   (v2.1+ packs), that block is the primary brief — use it plus the Next Best
   Action / Restart Prompt, and only dig into the other numbered sections when
   the actual work requires those details. Older packs without it: read and use
   the whole pack as before.
2. **Sanity-check it.** If the file is empty, the frontmatter cannot be parsed,
   or it is missing all of: a Next Best Action / Exact Next Steps, a Restart
   Prompt, and any recognisable section structure — treat it as unusable. Do
   NOT guess. Rescue: (a) say the saved handoff appears unusable, (b) try the
   next-newest dated handoff in the same folder (one attempt), (c) if none
   works, ask the user to paste a handoff or re-run `/sessionhandoff` in the
   old chat if it still exists.
3. **Follow the links, if there are any** (this is the difference between reading
   one file and using the vault as memory):
   - Collect wikilinks from the `related:` frontmatter list and from inline
     `[[wikilinks]]` in the body (most often under a `## Related Notes` section, or
     a project-note link near the top).
   - Resolve each one against the vault (a wikilink is a note name, not a literal
     path — search for a file with that name anywhere in the vault, same as
     Obsidian would).
   - Read the ones that resolve. Cap it at roughly the 3-5 most relevant (the
     project note first, then lessons/fixes/decisions) — don't pull in the entire
     vault for one resume.
   - If a link doesn't resolve to an existing file, don't fail or fabricate content
     for it — just skip it silently (stale links happen; it's not worth flagging
     unless it's the project note itself that's missing).
4. Brief the user in a SHORT block — at most 5 lines: project loaded, goal,
   next best action, any urgent warning, "continuing now". If a linked project
   note materially changes what the handoff says, fold that in.

   **Anti-dump rule (mandatory, credit-critical):** do NOT reprint the full
   Session Handoff Pack, the whole Restart Prompt, the entire "What Has Already
   Been Done" section, or long history — unless the user explicitly asks to see
   them. The pack is on disk; the brief is enough.
5. Immediately continue with the handoff's "Next Best Action" (v2 packs) or the
   first item under "Exact Next Steps" (older handoffs) — don't wait to be told
   to start. If the pack has a "Copy-Paste Restart Prompt" section, treat its
   instructions (including model/tool and do-not-change rules) as the brief.
6. Do not restart from scratch, and do not re-explain history the handoff (or its
   linked notes) already cover unless the user asks for more detail.

If the handoff has no frontmatter and no wikilinks (a plain-markdown handoff from
Normal Mode, or one saved before this vault-linking upgrade existed), just read
and summarise it on its own — that's a normal, expected case, not an error.

## Step 3 — If not found

Do not guess or fabricate a project history. Tell the user plainly that no saved
handoff was found in the usual locations, and ask them to paste the handoff note
from their previous session (or the Resume Prompt block if that's what they have).
Once pasted, treat it exactly like a file that was found in Step 2 (including
attempting to resolve any wikilinks it contains, if a vault is available).
