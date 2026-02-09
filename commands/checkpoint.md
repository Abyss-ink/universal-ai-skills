---
description: Create a git checkpoint commit before risky changes
allowed-tools: Bash
---

Create a checkpoint commit with all current changes. Follow these steps:

1. Run `git status` to see all changes
2. If there are changes (staged or unstaged), run `git add -A`
3. Generate a concise commit message prefixed with "checkpoint:" that summarizes the current state
4. Commit with: `git commit -m "checkpoint: <description>"`
5. Confirm the checkpoint was created by showing the commit hash

If there are no changes to commit, inform the user that the working tree is clean.
