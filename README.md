# Ludwright demo

The smallest game that keeps [Ludwright](https://github.com/hprewa/ludwright)'s state contract: a
title screen, then hold the right arrow key, or a finger or mouse button on the game, to move the
box to the goal.

It is also Ludwright's example of a game repo. Its CI calls Ludwright's game workflow at a pinned
Ludwright commit, so every branch gets its tests run and a dev build, and every merge to main goes
to itch.io.

- Play it: https://hprewa.itch.io/ludwright-demo
- Dev builds, one per branch: https://hprewa.github.io/ludwright-demo/
- Every CI run, its verdict and why, in the evaluator: https://hprewa.github.io/ludwright-demo/evaluator/

## What's here

| Path | What it is |
| --- | --- |
| `game/` | The Godot 4.8 project |
| `tests/demo_test.gd` | The hidden test: plays the game headless with the real key, through Ludwright's runner |
| `tests/demo_web.js` | The same plan, played in a browser, with the keyboard and on a phone |
| `ludwright.json` | Where the game, its tests and its itch.io page are |
| `.github/workflows/ludwright.yml` | CI: Ludwright's game workflow, at the pinned Ludwright commit |
| `AGENTS.md`, `PLAN.md`, `PROGRESS.md`, `DECISIONS.md`, `design.md`, `style-guide.md` | The project files; AGENTS.md says what each holds |

## Run the tests

Ludwright's scripts run from a copy of Ludwright in `.ludwright/`, at the commit CI pins:

```
pin=$(grep -o 'game.yml@[0-9a-f]*' .github/workflows/ludwright.yml | cut -d@ -f2)
[ -d .ludwright ] || git clone -q https://github.com/hprewa/ludwright .ludwright
git -C .ludwright fetch -q origin && git -C .ludwright checkout -q "$pin"
export GODOT=$(.ludwright/tools/get_godot.sh)   # Godot 4.8, checked against its SHA-512
python3 .ludwright/tools/game.py test           # PASS tests/demo_test.gd: START READY PROGRESS COMPLETION
```

CI runs the same, then exports the game for the web and plays it in a browser (Ludwright's
README, "Game repos").

## Licence

MIT: see `LICENSE`.
