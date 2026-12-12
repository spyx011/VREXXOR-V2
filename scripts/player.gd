
extends CharacterBody2D

const SPEED = 130.0
const JUMP_VELOCITY = -300.0
const DEATH_Y = 1500.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var is_dead := false

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	if is_dead:
		return

	if not is_on_floor():
		velocity.y += gravity * delta

	# Jump: keyboard and mobile
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Move: keyboard and mobile
	var direction := Input.get_axis("move_left", "move_right")

	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true

	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")

	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	# Die when falling off the map
	if global_position.y > DEATH_Y:
		die()

func die() -> void:
	if is_dead:
		return

	is_dead = true

	var current_scene := get_tree().current_scene
	if current_scene != null:
		GameProgress.current_level = current_scene.scene_file_path

	get_tree().change_scene_to_file("res://scenes/death_screen.tscn")
