# Progress

Where the demo stands, step by step. Read "Now" first. Every step's branch updates this file
before its pull request, so Harsh's merge approves the step and records it at once. Under each
done step, an indented line gives its evidence. Items that name Harsh are his to do. PLAN.md has
what each part builds; DECISIONS.md has the reasons.

## Now

- Last step: 1.1 The demo moves here from Ludwright (pull request #1).
- Next step: none. A new step is written here when Harsh asks for a change.
- Waiting on Harsh: play the dev build of 1.1, then merge pull request #1 to approve it.
- Prod: https://hprewa.itch.io/ludwright-demo served bd25498, from Ludwright's own repo, when last checked on 2026-12-19. The merge of 1.1 moves prod here.
- Dev builds: https://hprewa.github.io/ludwright-demo/ lists every branch's build.
- Known limit: the conductor in the pinned Ludwright (bd25498) works only in Ludwright's own repo. It works in any repo from Ludwright's step 2.13, which ran this step from its branch, so `.ludwright/tools/conductor.py` works here once the pin moves to 2.13's merge or later.

## Part 1: Own repo

Status: in progress. Done when, and Harsh's gate: PLAN.md.

- [x] 1.1 The demo moves here from Ludwright, with its project files and a pinned Ludwright, and goes branch, dev link, merge, itch.io from here
  - Pull request #1. The game, its hidden test and its web test came from Ludwright's main at bd25498 (games/contract_demo, contract/demo_test.gd, contract/demo_web.js), unchanged except the test's base, now `../.ludwright/contract/wright_test.gd`, and two comments that now point to Ludwright's contract. CI calls Ludwright's game workflow at bd25498 from this repo, its first call from another repo: GitHub named it hprewa/ludwright@bd25498 to the workflow, and the first run went green (50571349988) once Harsh turned Pages on, with the dev build at https://hprewa.github.io/ludwright-demo/dev/claude-part1-1-the-demo-moves-here/. Locally, with `.ludwright/` at the pin: the test passes all four checkpoints, fails (exit 1) on a planted game that never wins, and is REPLAN (exit 3) with a wrong base path; the web export reaches COMPLETION with the keyboard and on an emulated phone. The conductor ran the step from this repo, from Ludwright's 2.13 branch.
