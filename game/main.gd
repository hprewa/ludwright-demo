extends Node2D
# The smallest game that keeps Ludwright's state contract (its contract/CONTRACT.md):
# a title screen, then hold the right arrow (or a finger or mouse button on the
# game) to move the box to the goal.

const SPEED := 200.0
const GOAL_X := 511.0  # the box (20 from the left, 40 wide) stops against the goal at 571
const TITLE_FRAMES := 30

var frames := 0
var x := 0.0
var screen := "title"

@onready var state = $WrightState
@onready var player: ColorRect = $Player
@onready var label: Label = $Label


func _physics_process(delta):
	frames += 1
	if screen == "title" and frames >= TITLE_FRAMES:
		screen = "play"
	if screen == "play" and Input.is_action_pressed("move_right"):
		x = minf(x + SPEED * delta, GOAL_X)
		if x >= GOAL_X:
			screen = "won"
	player.position.x = 20.0 + x
	label.text = {"title": "Contract demo", "play": "Hold the right arrow key, or touch the screen, to reach the goal", "won": "You win! Delivered by the conductor."}[screen]
	state.publish({
		"screen": screen,
		"session_active": screen == "play",
		"input_enabled": screen == "play",
		"progress": {"x": snappedf(x, 0.1), "goal_x": GOAL_X},
	})
