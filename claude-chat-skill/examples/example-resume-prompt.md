# Example: Resume Prompt

This is the resume prompt format that the Session Handoff skill produces.
Copy the prompt text below, paste it into a new chat, then paste the full
session handoff immediately below it.

---

## What the resume prompt looks like

```
Here is a session handoff from my previous chat. Read it carefully, then:

1. Summarise where we are in exactly 5 bullet points.
2. Continue with the first item in the Exact Next Steps list.

Do not restart from scratch. Do not ask me to re-explain anything already
covered in the handoff.

[PASTE THE FULL SESSION HANDOFF BELOW THIS LINE]

# Session Handoff — Personal Budget Dashboard — 2026-07-01

## Current Project
Project name: Personal Budget Dashboard
...
[rest of the handoff]
```

---

## What Claude does with it

When you paste the resume prompt followed by the full handoff into a new
chat, Claude will:

1. Read the entire handoff
2. Summarise the project state in exactly 5 bullet points, so you can
   confirm it understood correctly before work continues
3. Start the first item from the Exact Next Steps list without waiting to
   be asked

---

## Tips

- Paste the **full handoff** below the resume prompt, not just the next
  steps section — Claude needs the full context to avoid asking questions
  already answered in the handoff.
- If Claude asks for information already in the handoff, paste the relevant
  section again and remind it to re-read.
- You can start the new chat with just the resume prompt and handoff — you
  do not need to re-introduce yourself or explain the project again.
- If you want to redirect after the handoff summary, just tell Claude which
  step to start with instead of letting it pick the first one.
