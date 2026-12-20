# Progress

Where the demo stands, step by step. Read "Now" first. Every step's branch updates this file
before its pull request, so Harsh's merge approves the step and records it at once. Under each
done step, an indented line gives its evidence. Items that name Harsh are his to do. PLAN.md has
what each part builds; DECISIONS.md has the reasons.

## Now

- Last step: 1.5 Centre the goal on the screen (pull request #6), from issue #4.
- Next step: none. A new step is written here when Harsh asks for a change.
- Waiting on Harsh: play the dev build of 1.5 and merge pull request #6, which closes issue #4.
- Prod: https://hprewa.itch.io/ludwright-demo served 2b9a716 (the merge of 1.4) when last checked, on 2026-12-20.
- Dev builds: https://hprewa.github.io/ludwright-demo/ lists every branch's build.
- Runs: https://hprewa.github.io/ludwright-demo/evaluator/ has every CI run since 1.3, and the planted runs Ludwright's block cards link (branches claude/planted-*, never merged).

## Part 1: Own repo

Status: in progress. Done when, and Harsh's gate: PLAN.md.

- [x] 1.1 The demo moves here from Ludwright, with its project files and a pinned Ludwright, and goes branch, dev link, merge, itch.io from here
  - Pull request #1, merged 2026-12-20 after Harsh played the dev build; prod served 1e039b4 (run 50572614391), the first from this repo. The game, its hidden test and its web test came from Ludwright's main at bd25498 (games/contract_demo, contract/demo_test.gd, contract/demo_web.js), unchanged except the test's base, now `../.ludwright/contract/wright_test.gd`, and two comments that now point to Ludwright's contract. CI calls Ludwright's game workflow at bd25498 from this repo, its first call from another repo: GitHub named it hprewa/ludwright@bd25498 to the workflow, and the first run went green (50571349988) once Harsh turned Pages on, with the dev build at https://hprewa.github.io/ludwright-demo/dev/claude-part1-1-the-demo-moves-here/. Locally, with `.ludwright/` at the pin: the test passes all four checkpoints, fails (exit 1) on a planted game that never wins, and is REPLAN (exit 3) with a wrong base path; the web export reaches COMPLETION with the keyboard and on an emulated phone. The conductor ran the step from this repo, from Ludwright's 2.13 branch.
- [x] 1.2 Pin Ludwright at its step 2.14, which brings its process gates: DECISIONS.md only grows at the bottom, and main takes green merges only
  - Pull request #2. CI now calls Ludwright's game workflow at 18ef453, Ludwright's main after its step 2.14, so the tests job also fails if an old line of DECISIONS.md changes. The conductor ran this step from `.ludwright/` at the pin, which clears 1.1's known limit. main's ruleset (pull requests only, game / tests, game / web and game / dev green, no force-push or deletion) is checked by `.ludwright/tools/gates.py ruleset`. Merged 2026-12-20; prod served 0de0ad3 (run 50611298816). Harsh put the ruleset on, and `gates.py ruleset` passes.
- [x] 1.3 Pin Ludwright at its step 2.15, which brings the evaluator: every CI run recorded, checked and readable on this repo's Pages site
  - Pull request #3. CI now calls Ludwright's game workflow at 55224b8, Ludwright's main after its step 2.15. Its new record job runs after every run, passed or not, records the run for the evaluator, plays the page to check it shows the run, and only then publishes it to gh-pages under runs/; this step's run is the first published anywhere. The dev job keeps each web play's log next to its screenshot. The Pages front page links the evaluator. Merged 2026-12-20; prod served 7f88b9e (run 50615195568). Harsh opened issue #4 from a note in the evaluator: it arrived prefilled with the run, its verdict and the note.
- [x] 1.4 Pin Ludwright at its step 2.16, which brings the evaluator's fixes: a failed log ends with why, a dev build it can't reach no longer breaks the page, and screenshots are checked to load
  - Pull request #5. CI now calls Ludwright's game workflow at 16d9b98, Ludwright's main after its step 2.16. The seven claude/planted-* branches stay as they are, unmerged, for the block cards. Merged 2026-12-20; prod served 2b9a716 (run 50626704117).
- [x] 1.5 Centre the goal on the screen, as Harsh's note in the evaluator asked (issue #4)
  - Pull request #6. The green bar moves from x 360 to the middle of the 1152 × 648 screen (x 571 to 581, y 294 to 354); the box runs along its bottom edge and now travels 511 pixels instead of 300 (GOAL_X), so it still stops against it. design.md and style-guide.md say so. Locally: the hidden test passes (COMPLETION at frame 186, inside its 300), and the web export reaches COMPLETION with the keyboard and on an emulated phone; measured in both screenshots, the bar's centre is at 50% across and 50% down (keyboard 0.500, 0.499; phone 0.498, 0.499).
