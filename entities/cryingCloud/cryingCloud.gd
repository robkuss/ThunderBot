extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimatedSprite2D.play("default")

func _process(delta):
	if (!$AudioStreamPlayer2D.playing):
		$AudioStreamPlayer2D.play()

func _on_player_interaction(body):
	if body.name == "player":
		body.cryingCloud()


func _on_player_exited(body):
	if body.name == "player":
		body.restoreHealthReducement()
