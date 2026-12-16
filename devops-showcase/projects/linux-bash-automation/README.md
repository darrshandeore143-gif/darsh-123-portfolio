# Linux & Bash Automation

Small, tested shell scripts for the jobs a Cloud/DevOps engineer actually
does on a Linux box: reading logs, taking backups, and checking health.

| Script | What it does |
|--------|--------------|
| `scripts/log_analyzer.sh` | Summarises an access log: top IPs, status codes, top paths, 5xx error rate |
| `scripts/backup_rotate.sh` | Timestamped `tar.gz` backup of a directory, keeps newest N, rotates the rest |
| `scripts/health_check.sh` | HTTP endpoint checks + disk threshold, cron/CI-friendly exit codes |

## Usage

```bash
chmod +x scripts/*.sh
./scripts/log_analyzer.sh /var/log/nginx/access.log
./scripts/backup_rotate.sh ~/app-data ~/backups 5
./scripts/health_check.sh http://localhost:8080/healthz https://example.com
# cron example: health check every 5 minutes, log failures
# */5 * * * * /path/to/health_check.sh http://localhost:8080/healthz >> ~/health.log 2>&1
```

## Tests

```bash
bash tests/run_tests.sh
```

The tests build a sample log, verify counts, run three backups with
rotation, and confirm the health check fails loudly for a down service.
They also run in this repo's GitHub Actions CI.

## Habits these scripts follow

- `set -euo pipefail` (or explicit failure tracking where I need every check
  to run), quoted variables, usage messages, meaningful exit codes.
- No hard-coded paths or secrets; everything is an argument or env var
  (`DISK_THRESHOLD`).
- Output a human can read and a cron job can grep.

## What I learned

Bash is a real programming language with real footguns: word splitting,
exit-code swallowing in pipelines, and `ls` parsing. Writing tests for
shell scripts felt unusual at first — then it caught a rotation bug before
it could delete the wrong backups.
