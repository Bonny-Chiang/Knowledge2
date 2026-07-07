# Auto Push Hook

Install the post-commit auto-push hook with:

```bash
sh scripts/install-auto-push-hook.sh
```

After installation, every successful commit on a branch with an upstream will attempt a `git push`.
