# Pagebound

- Start with `README.md` for the project overview and `AGENTS.md` for local rules. Run `bd ready` for available work.
- In `Main.tscn`, `FirstPlayableRuntime` gets the persistent shell from `GameBootstrap.boot_refs`. On each start or retry, `RunParty` spawns the player and Dog and binds camera follow. `RunHudControls` caches HUD references.
- Find run logic in `src/runtime/`, resources in `data/` and their GDScript definitions in `src/data/`.
- Read `docs/game.md` for the rules and `docs/content.md` for the roster. Look up tuning in `docs/items.md` and `docs/weapons.md`.
- See `docs/development.md` for setup and checks. `tests/smoke/run_lifecycle_smoke_check.gd` covers startup and retries.
