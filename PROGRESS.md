# Progress

Where the demo stands, step by step. Read "Now" first. Every step's branch updates this file
before its pull request, so Harsh's merge approves the step and records it at once. Under each
done step, an indented line gives its evidence. Items that name Harsh are his to do. PLAN.md has
what each part builds; DECISIONS.md has the reasons.

## Now

- Last step: 1.2 Pin Ludwright at its step 2.14 (pull request #2).
- Next step: none. A new step is written here when Harsh asks for a change.
- Waiting on Harsh: put main's ruleset on (Settings, Rules, Rulesets), since the workspace can't change settings; then play the dev build of 1.2 and merge pull request #2.
- Prod: https://hprewa.itch.io/ludwright-demo served 1e039b4 (the merge of 1.1) when last checked, on 2026-12-20.
- Dev builds: https://hprewa.github.io/ludwright-demo/ lists every branch's build.

## Part 1: Own repo

Status: in progress. Done when, and Harsh's gate: PLAN.md.

- [x] 1.1 The demo moves here from Ludwright, with its project files and a pinned Ludwright, and goes branch, dev link, merge, itch.io from here
  - Pull request #1, merged 2026-12-20 after Harsh played the dev build; prod served 1e039b4 (run 50572614391), the first from this repo. The game, its hidden test and its web test came from Ludwright's main at bd25498 (games/contract_demo, contract/demo_test.gd, contract/demo_web.js), unchanged except the test's base, now `../.ludwright/contract/wright_test.gd`, and two comments that now point to Ludwright's contract. CI calls Ludwright's game workflow at bd25498 from this repo, its first call from another repo: GitHub named it hprewa/ludwright@bd25498 to the workflow, and the first run went green (50571349988) once Harsh turned Pages on, with the dev build at https://hprewa.github.io/ludwright-demo/dev/claude-part1-1-the-demo-moves-here/. Locally, with `.ludwright/` at the pin: the test passes all four checkpoints, fails (exit 1) on a planted game that never wins, and is REPLAN (exit 3) with a wrong base path; the web export reaches COMPLETION with the keyboard and on an emulated phone. The conductor ran the step from this repo, from Ludwright's 2.13 branch.
- [x] 1.2 Pin Ludwright at its step 2.14, which brings its process gates: DECISIONS.md only grows at the bottom, and main takes green merges only
  - Pull request #2. CI now calls Ludwright's game workflow at 18ef453, Ludwright's main after its step 2.14, so the tests job also fails if an old line of DECISIONS.md changes. The conductor ran this step from `.ludwright/` at the pin, which clears 1.1's known limit. main's ruleset (pull requests only, game / tests, game / web and game / dev green, no force-push or deletion) is checked by `.ludwright/tools/gates.py ruleset`.
