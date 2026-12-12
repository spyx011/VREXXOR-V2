
extends Node

var music_player: AudioStreamPlayer

func _ready():
	music_player = AudioStreamPlayer.new()
	add_child(music_player)

	music_player.stream = load("res://audio/sub_clair-indian-phonk-instrumental-594713.mp3")
	music_player.volume_db = -16.4
	music_player.finished.connect(_on_music_finished)
	music_player.play()

func _on_music_finished():
	music_player.play()
