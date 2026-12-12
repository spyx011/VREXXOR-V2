
extends Button

@export var action_name: String = "move_left"

func _ready() -> void:
	button_down.connect(_on_button_down)
	button_up.connect(_on_button_up)

func _on_button_down() -> void:
	Input.action_press("move_left")

func _on_button_up() -> void:
	Input.action_release(action_name)

func _exit_tree() -> void:
	Input.action_release(action_name)
