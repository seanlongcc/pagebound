# Working on Pagebound

- Use Godot 4.6.2 and GDScript. Start with [development notes](docs/development.md) for code locations and test commands.
- Run `bd prime` and check existing issues before creating or claiming work. Keep progress in Beads. Close with evidence and include the updated `.beads/issues.jsonl` export.
- For gameplay changes, read the relevant [rules](docs/game.md), [content](docs/content.md), [weapon](docs/weapons.md) or [item](docs/items.md) entry. Use existing IDs. Record the source and any intentional tuning change in the issue. Keep resources, fallback data and tests aligned.
- Keep scene wiring in the runtime and put behavior in focused scripts. Prefer a sibling helper or test over growing a script past 800 lines.
- Run affected checks, inspect `git diff --check` and `git status --short --branch`, and report any failures. Keep unrelated local changes out of commits.
- Use branches such as `feat/chapter-select` or `fix/pickup-reset` and Conventional Commits. Commit or publish only when requested.
