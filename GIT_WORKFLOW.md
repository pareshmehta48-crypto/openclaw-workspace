# Simple Git Workflow (Paresh)

Use this exact flow daily:

1. Check changes
```bash
git st
```

2. Stage everything
```bash
git add .
```

3. Commit with a clear message
```bash
git cm "describe what changed"
```

4. Verify latest commit
```bash
git last
```

## Useful quick commands

- Full status: `git status`
- Recent history: `git lg`
- See file-level changes: `git diff`
- Undo unstaged changes in one file:
  - `git restore <file>`

## Good commit message style

- `fix memory initialization`
- `add push-to-talk helper script`
- `update user preferences`

Keep messages short, specific, and action-focused.
