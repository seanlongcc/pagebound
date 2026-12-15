# Pagebound work queue

Run [Beads](https://github.com/steveyegge/beads) from the repository root. On Windows with Beads installed in WSL, use `wsl.exe --exec bd ready` or run the commands below in WSL.

| Goal | Command |
| --- | --- |
| See current project instructions | `bd prime` |
| Pick an available task | `bd ready --exclude-type epic --limit 100` |
| Find dependencies | `bd blocked` |
| See all open work, including epics | `bd list --status=open --limit 0` |
| Review and claim an issue | `bd show <id>` then `bd update <id> --claim` |
| Record completion | `bd close <id> --reason "What changed and how it was verified"` |

Keep requirements and acceptance criteria on the issue. Use the [game guides](../README.md#develop) for lasting rules. Refresh `issues.jsonl` with `bd export -o .beads/issues.jsonl` and include the snapshot with the work. Use `bd dolt push` to sync the issue database.
