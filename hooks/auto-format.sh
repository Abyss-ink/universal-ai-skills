#!/bin/bash
# Auto-format files after Write/Edit operations
# Hook: PostToolUse with matcher "Write|Edit"
#
# Detects file type by extension and runs the appropriate formatter:
# - Prettier for JS/TS/CSS/HTML/JSON/MD/YAML/GraphQL/Vue/Svelte
# - Black for Python
#
# Runs async so it never blocks Claude's next action.
#
# Usage in ~/.claude/settings.json:
#   "PostToolUse": [{
#     "matcher": "Write|Edit",
#     "hooks": [{
#       "type": "command",
#       "command": "/path/to/auto-format.sh",
#       "async": true,
#       "timeout": 30
#     }]
#   }]

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.filePath // empty')

if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

EXT="${FILE_PATH##*.}"

case "$EXT" in
  js|jsx|ts|tsx|css|scss|less|html|json|md|mdx|yaml|yml|graphql|vue|svelte)
    npx --yes prettier --write "$FILE_PATH" 2>/dev/null
    ;;
  py)
    if python3 -m black --version &>/dev/null; then
      python3 -m black --quiet "$FILE_PATH" 2>/dev/null
    elif command -v black &>/dev/null; then
      black --quiet "$FILE_PATH" 2>/dev/null
    fi
    ;;
esac

exit 0
