# Working on the Ludwright demo

Instructions for any coding agent in this repo: Claude Code (CLAUDE.md imports this file), Codex,
Cursor, Antigravity, Gemini CLI and others.

This repo is one game: the Ludwright demo, the smallest game that keeps Ludwright's state contract
(README.md). It is made with Ludwright (https://github.com/hprewa/ludwright), which gives it its
process, its checks and its deploys, at the commit `.github/workflows/ludwright.yml` pins. Harsh
owns the repo and approves every step by merging its pull request.

## Start of every session

1. `PROGRESS.md`, the "Now" section: the last step, the next one, and what waits on Harsh.
2. `PLAN.md`: the parts in order, with their done-when criteria.
3. The newest entries, at the bottom, of `DECISIONS.md`.
4. `design.md` and `style-guide.md`: the game's rules and its look.
5. Set up `.ludwright/` at the pinned commit (README.md, "Run the tests").

Then do only the next open step. Never jump ahead.

## Project files

| File | What it holds | When it changes |
| --- | --- | --- |
| `AGENTS.md` | How agents work here (this file) | When the way of working changes |
| `PLAN.md` | The parts in order: what each builds, done when, what Harsh checks, status | A part's status when it starts or ends; anything else only in a step Harsh approves, with a DECISIONS.md line |
| `PROGRESS.md` | Now; every step with its state and evidence | In every step |
| `DECISIONS.md` | Every non-obvious choice, dated, with why. Append-only | Whenever a choice is made |
| `design.md` | The game's rules: core loop, controls, win and lose, each mechanic with its check | Only in a step Harsh approves, with the tests that check it |
| `style-guide.md` | The game's look | Only in a step Harsh approves |
| `ludwright.json` | Where the game, its tests and its itch.io page are | When one of them moves |
| `README.md` | What the game is, and how to run its tests | When a command changes |

## Keep the record up to date

Every step's branch updates these before its pull request, so Harsh's merge approves the step and
records it at once:

- **PROGRESS.md.** Tick the step and put one indented evidence line under it: what was built, how
  it was proven (tests, CI run, dev link) and the pull request. Rewrite "Now". When you have
  checked the previous step's merge and prod, add them to its evidence line.
- **DECISIONS.md.** One dated line for every non-obvious choice, with why. Never edit or delete
  an old line: to change a decision, add a new one that says what it replaces. CI fails if an
  old line changes (Ludwright's `gates.py decisions`).
- **PLAN.md.** The part's status when a part starts or ends.

Evidence lines are indented, so the conductor skips them. Don't name Harsh in an open step's own
line: the conductor treats items that name him as his to do.

## How a step runs

Each step goes through Ludwright's conductor: its skill,
`.ludwright/.agents/skills/conductor/SKILL.md`, and its helper, run from this repo's root:
`python3 .ludwright/tools/conductor.py next` (then `start`, `pr`, `status`, `handover` and `prod`).
It finds the step, makes its branch, opens the pull request, reads CI, writes the handover card
with the dev link and, after Harsh merges, checks that itch.io serves the merge.

- One step per branch, named `claude/part<id>-<words>`, made from the latest `main`.
- Every step ends with a dev build Harsh plays:
  `https://hprewa.github.io/ludwright-demo/dev/<branch, with / as ->/`.
- A change to the game changes its tests with it. A new test is shown failing on the missing
  feature before it is trusted, and every earlier test must keep passing.
- When a step adds or changes a block (a mechanic, a test, a file the process relies on), say in
  plain words what it is, why it's there and how to see it work.

## CI

`.github/workflows/ludwright.yml` calls Ludwright's game workflow at the pinned commit on every
push to every branch: the game's tests (`game / tests`), a web export (`game / web`), the dev
build, played in a browser with the keyboard and on a phone, before and after it is published
(`game / dev`), and on main, prod on itch.io (`game / prod`). After every run, passed or not,
`game / record` records it for the evaluator on the Pages site. To use a newer Ludwright, a step
changes the commit after the `@`, and its CI must pass with it.

## Git rules

- **Never merge.** Don't run `git merge`, merge or rebase other branches into the working branch,
  or merge pull requests. Commit and push to the working branch only; Harsh does every merge. If a
  push is rejected because the remote has new commits, stop and say so.
- **A merge link every time.** After every push, make sure an open pull request from the working
  branch to `main` exists (open one if not) and give Harsh its link.
- **Start fresh after a merge.** Once the branch's pull request is merged, restart the branch
  from the latest `main` before new work.
- **Keep it simple.** When something is replaced, delete the old code and docs rather than
  leaving them behind with pointers.
- **main takes green merges only.** A GitHub ruleset lets main change only through a pull
  request whose checks passed; `python3 .ludwright/tools/gates.py ruleset` checks it.

## Chat first, then handoffs

Do everything you can from chat. When the work needs something only Harsh can do (an account, a
secret, a setting you can't reach, a check on his phone, or the approving merge), hand it off: say
what is needed and why; give numbered steps with exact links and the names of buttons and fields;
say what he should see when it has worked; and say what to reply, never a secret, because secrets
go straight into GitHub secrets. Add the handoff to "Waiting on Harsh" in PROGRESS.md's Now, and
when he reports back, check it yourself before going on.

## Hosting

- Code: `hprewa/ludwright-demo` on GitHub. Public, because GitHub Pages needs that on a free plan.
- Dev builds: GitHub Pages, served from the `gh-pages` branch, which CI writes.
  https://hprewa.github.io/ludwright-demo/ lists them.
- Evaluator: https://hprewa.github.io/ludwright-demo/evaluator/, every CI run with its verdict,
  timeline, logs and screenshots. Read a run there, not in the raw results.
- Prod: https://hprewa.itch.io/ludwright-demo, pushed by butler with the repo's GitHub secret
  `BUTLER_API_KEY`, never in code or chat.

## Licence

MIT (`LICENSE`).
