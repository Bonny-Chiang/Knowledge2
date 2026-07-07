# Dialogue Log Automation

Install the daily dialogue logger with:

```bash
sh scripts/install-codex-dialogue-log-launchagent.sh
```

The logger uses:

- `workspace/active/Codex-Dialogue-Log/today-summary.md` as the daily summary input
- `workspace/active/Codex-Dialogue-Log/YYYY-MM-DD.md` as the daily log output
- a launchd job that runs at `23:55`
