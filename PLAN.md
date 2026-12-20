# Plan

The agreed order of work for the demo. PROGRESS.md says where we are, step by step. This file
changes only through a pull request Harsh merges, with a DECISIONS.md line saying why. The one
exception is a part's status, which the step that starts or ends the part updates.

The demo isn't made through Ludwright's chronology (brief, tests first, walking skeleton and so
on). It was built in Ludwright's own repo, in its Part 2, to prove the state contract and the
delivery loop, and it is Ludwright's example of a game repo. So its plan starts with the move
here. Each part ends at a gate Harsh checks.

## Parts

| Part | What gets built | Done when | Harsh checks | Status |
| --- | --- | --- | --- | --- |
| 1 Own repo | The demo, its tests and its project files, moved here from Ludwright, with CI that calls Ludwright's game workflow at a pinned commit | A step goes branch, dev link, merge, itch.io from this repo, and itch.io serves this repo's merge; the repo runs at a Ludwright with its process gates (DECISIONS.md only grows at the bottom; main takes green merges only) | Play the dev build, merge, and see itch.io serve the merge | In progress |
