extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimatedSprite2D.play("default")

func _process(delta):
	if (!$AudioStreamPlayer2D.playing):
		$AudioStreamPlayer2D.play()

func _on_player_interaction(body):
	if body.name == "player":
		body.sleepingCloud()


func _on_player_left(body):
	if body.name == "player":
		body.restoreSpeed()
