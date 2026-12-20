# Design

The demo's rules: what it is, how it's played, and the check for each mechanic. The hidden test,
`tests/demo_test.gd`, plays these checks headless through Ludwright's runner, and
`tests/demo_web.js` plays them in a browser. Both read only the state the game publishes
(Ludwright's state contract), never its nodes.

## Core loop

The title screen shows for 30 physics frames, half a second. Then one move: hold to push the box
right, at 200 pixels a second, until it reaches the goal, 511 pixels away, in the middle of the screen.

## Controls

| Action | Keyboard | Touch and mouse |
| --- | --- | --- |
| `move_right` | The right arrow, held | A finger or the left mouse button, held anywhere on the game |

## Win and lose

- Win: the box reaches the goal. The screen says "You win! Delivered by the conductor." and the
  session ends.
- Lose: none.

## Mechanics and their checks

| Mechanic | Check, in the published state | Checkpoint |
| --- | --- | --- |
| The game boots and publishes its state | The state is valid | START |
| The title gives way to play | `session_active` and `input_enabled` are true, and `progress.x` is 0 | READY |
| Holding `move_right` moves the box | `progress.x` rises once it is held | PROGRESS |
| Reaching the goal wins | `screen` is `"won"` and `session_active` is false | COMPLETION |
