#!/bin/bash
# Post-compaction context recovery
# Hook: SessionStart with matcher "compact"
#
# After context compaction, critical information is lost. This hook restores:
# - Current git branch and recent commits
# - Modified/staged files
# - The original session prompt (extracted from transcript)
#
# Usage in ~/.claude/settings.json:
#   "SessionStart": [{
#     "matcher": "compact",
#     "hooks": [{
#       "type": "command",
#       "command": "/path/to/post-compaction-context.sh"
#     }]
#   }]

INPUT=$(cat)
TRANSCRIPT_PATH=$(echo "$INPUT" | jq -r '.transcript_path // empty')
CWD=$(echo "$INPUT" | jq -r '.cwd // empty')

echo "=== POST-COMPACTION CONTEXT RECOVERY ==="
echo ""

# Git context
if [ -n "$CWD" ] && [ -d "$CWD/.git" ]; then
  BRANCH=$(git -C "$CWD" branch --show-current 2>/dev/null)
  echo "## Git Context"
  echo "- Branch: $BRANCH"
  echo "- Recent commits:"
  git -C "$CWD" log --oneline -5 2>/dev/null | while read -r line; do
    echo "  $line"
  done
  echo ""
  MODIFIED=$(git -C "$CWD" diff --name-only 2>/dev/null)
  STAGED=$(git -C "$CWD" diff --cached --name-only 2>/dev/null)
  if [ -n "$MODIFIED" ] || [ -n "$STAGED" ]; then
    echo "- Modified files:"
    { echo "$MODIFIED"; echo "$STAGED"; } | sort -u | while read -r f; do
      [ -n "$f" ] && echo "  $f"
    done
    echo ""
  fi
fi

# Extract initial session prompt from transcript
if [ -n "$TRANSCRIPT_PATH" ] && [ -f "$TRANSCRIPT_PATH" ]; then
  FIRST_PROMPT=$(jq -r 'select(.type == "human") | .message // empty' "$TRANSCRIPT_PATH" 2>/dev/null | head -1)
  if [ -z "$FIRST_PROMPT" ]; then
    # Try alternative transcript format — array of content blocks
    FIRST_PROMPT=$(jq -r '
      select(.role == "user" or .type == "human")
      | if .content then
          if (.content | type) == "string" then .content
          elif (.content | type) == "array" then
            [.content[] | select(.type == "text") | .text] | join("\n")
          else empty
          end
        elif .message then .message
        else empty
        end
    ' "$TRANSCRIPT_PATH" 2>/dev/null | head -80)
  fi
  if [ -n "$FIRST_PROMPT" ]; then
    echo "## Original Session Prompt"
    echo "$FIRST_PROMPT" | head -80
    echo ""
    CHAR_COUNT=${#FIRST_PROMPT}
    if [ "$CHAR_COUNT" -gt 4000 ]; then
      echo "(truncated — original prompt was ${CHAR_COUNT} characters)"
    fi
  fi
fi

echo "=== END CONTEXT RECOVERY ==="
