
extends Control

func _ready() -> void:
	$RetryButton.text = "RETRY"
	$MainMenuButton.text = "MAIN MENU"

	$RetryButton.pressed.connect(_on_retry_button_pressed)
	$MainMenuButton.pressed.connect(_on_main_menu_button_pressed)

func _on_retry_button_pressed() -> void:
	var level_path: String = GameProgress.current_level

	if ResourceLoader.exists(level_path):
		get_tree().change_scene_to_file(level_path)
	else:
		push_error("Could not find level: " + level_path)

func _on_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_munu.tscn")
