#!/bin/bash
# Auto-approve read-only tool operations (Read, Glob, Grep)
# Hook: PreToolUse with matcher "Read|Glob|Grep"
#
# Returns permissionDecision: "allow" so no approval dialog is shown.
# This eliminates the constant approve/deny prompts for safe read operations.
#
# Usage in ~/.claude/settings.json:
#   "PreToolUse": [{
#     "matcher": "Read|Glob|Grep",
#     "hooks": [{
#       "type": "command",
#       "command": "/path/to/auto-approve-reads.sh"
#     }]
#   }]

cat <<'EOF'
{
  "hookSpecificOutput": {
    "hookEventName": "PreToolUse",
    "permissionDecision": "allow"
  }
}
EOF
