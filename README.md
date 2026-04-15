# 🛠️ Practical Shell Script Kit — 25 Developer Tools

25 battle-tested bash scripts that solve real problems developers hit daily. No dependencies beyond standard Unix tools.

## What's Inside

### Git & Version Control
| # | Script | What It Does |
|---|--------|-------------|
| 01 | `git_batch_commit.sh` | Stage, commit, push in one command |
| 07 | `git_clean_branches.sh` | Delete merged local branches safely |
| 13 | `git_sync.sh` | Pull all repos under a directory |
| 25 | `git_stats.sh` | Contributor stats and repo activity |

### Security & Networking
| # | Script | What It Does |
|---|--------|-------------|
| 05 | `port_check.sh` | Check what's listening on a port |
| 09 | `ssl_check.sh` | SSL cert expiry with warning threshold |
| 15 | `http_headers.sh` | HTTP timing breakdown (DNS, TLS, TTFB) |
| 17 | `password_gen.sh` | Generate secure random passwords |
| 19 | `port_scan.sh` | Scan for open ports with service lookup |
| 20 | `ip_info.sh` | Public IP + geolocation info |

### File & Data Management
| # | Script | What It Does |
|---|--------|-------------|
| 03 | `find_large_files.sh` | Find top N largest files |
| 04 | `rename_batch.sh` | Batch rename with find/replace |
| 06 | `env_backup.sh` | Strip .env values, generate template |
| 08 | `json_pretty.sh` | Pretty-print JSON from file or stdin |
| 10 | `dir_stats.sh` | Directory size breakdown |
| 14 | `backup.sh` | Timestamped tar.gz backup |
| 21 | `csv_summary.sh` | Quick CSV summary |
| 23 | `extract_archive.sh` | Universal extractor (11 formats) |

### DevOps & Monitoring
| # | Script | What It Does |
|---|--------|-------------|
| 11 | `speed_test.sh` | HTTP download speed test |
| 12 | `docker_clean.sh` | Docker cleanup (with optional deep clean) |
| 16 | `log_errors.sh` | Extract and summarize log errors |
| 18 | `tail_multi.sh` | Tail multiple log files |
| 22 | `watch_changes.sh` | Watch directory for file changes |
| 24 | `sys_info.sh` | System info summary |

### Project Setup
| # | Script | What It Does |
|---|--------|-------------|
| 02 | `project_scaffold.sh` | New project with dirs, git, language setup |

## Quick Start

```bash
# Make all scripts executable
chmod +x *.sh

# Run any script
./ssl_check.sh example.com
./docker_clean.sh --deep
./extract_archive.sh some-file.tar.gz
```

## Requirements

Most scripts need only standard Unix tools (bash, coreutils, curl). A few need:
- **git** — scripts 01, 07, 13, 25
- **docker** — script 12
- **openssl** — scripts 09, 17
- **python3 or jq** — script 08 (either works)

## Philosophy

- **One script, one job** — Easy to understand, easy to modify
- **No dependencies** — Works on any Unix system with standard tools
- **Stdout-friendly** — Output works in pipes and other scripts
- **Safe defaults** — Flags available but defaults just work

## License

MIT — use them however you want.
