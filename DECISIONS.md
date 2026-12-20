# Decisions

Append-only. Newest at the bottom. Each entry: date, decision, why. The demo's decisions before
2026-12-20 are in Ludwright's DECISIONS.md, from when it lived in Ludwright's repo.

- 2026-12-20: The demo lives in its own repo, hprewa/ludwright-demo, named after its itch.io page. Why: every game made with Ludwright gets a repo of its own, with its own assets, project files, dev builds and itch.io page, and Ludwright's repo holds no game (Ludwright's DECISIONS.md, 2026-12-19). The demo is the first.
- 2026-12-20: CI calls Ludwright's game workflow at a pinned commit, not a branch: bd25498, Ludwright's main after its step 2.12. Ludwright's changes reach this game only when a step here moves the pin and its CI passes. Why: a change to Ludwright can't break the game unseen, and each build can be traced to the Ludwright that checked it.
- 2026-12-20: The game moved unchanged. Only the hidden test's base changed, to `../.ludwright/contract/wright_test.gd`, where every CI job checks Ludwright out, and two comments now point to Ludwright's contract. Why: a move that changes nothing else is proved by the same tests passing here.
- 2026-12-20: Locally, `.ludwright/` is a clone of Ludwright at the pinned commit, as in CI (README.md, "Run the tests"). Git ignores it, and Godot skips folders whose names start with a dot, so it never gets into the game. Why: an agent runs the checks CI will run, at the same version, before it pushes.
- 2026-12-20: The project files are the ones Ludwright's SPEC.md gives every game repo: AGENTS.md (CLAUDE.md imports it), PLAN.md, PROGRESS.md, DECISIONS.md, design.md, style-guide.md and ludwright.json. PLAN.md starts with the move, as Part 1, because the demo was built in Ludwright's repo before Ludwright's chronology of steps existed.
- 2026-12-20: MIT, like Ludwright, with hprewa as the copyright holder.
- 2026-12-20: CI moves to Ludwright 18ef453, its main after step 2.14, for its process gates: DECISIONS.md only grows at the bottom (checked in the tests job), and main takes green merges only (a GitHub ruleset). The conductor now runs from `.ludwright/` at the pin, which ends 1.1's known limit. PLAN.md's Part 1 now ends with the gates in place.
- 2026-12-20: main's ruleset is Ludwright's (`.ludwright/tools/gates.py ruleset`): no deletion, no force-push, pull requests only, and game / tests, game / web and game / dev must pass. Harsh puts it on in the repo's settings, because the workspace can't change settings; the conductor checks it after each merge.
