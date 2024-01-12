extends Area2D

var audio

func _ready():
	audio = $AudioStreamPlayer2D

func _on_player_interaction(body):
	if body.name == "player":
		audio.play()
		body.collect_wrench()
		queue_free()
