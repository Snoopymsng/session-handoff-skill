# Optional Claude Code hook for the sessionhandoff/resumehandoff skill pack.
#
# What this does:
#   Shows a short reminder message right after you manually type /clear,
#   telling you to run /resumehandoff to pick up your saved handoff.
#
# What this does NOT do:
#   - It does not run /clear for you. You still type that yourself.
#   - It does not run /resumehandoff for you. You still type that yourself.
#   - It has no effect on the sessionhandoff or resumehandoff skills — both
#     work exactly the same with or without this hook installed.
#
# This script is only invoked by Claude Code itself, via the SessionStart
# hook with matcher "clear" (see optional-clear-reminder-hook.md for the
# settings.json wiring). It is never called by the skills directly.

$output = @{
    hookSpecificOutput = @{
        hookEventName = "SessionStart"
        systemMessage = "Session cleared. To continue from your saved handoff, type /resumehandoff."
    }
} | ConvertTo-Json -Depth 5

Write-Output $output
