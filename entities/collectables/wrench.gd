extends Area2D

func _on_player_interaction(body):
	if body.name == "player":
		body.collect_wrench()
		queue_free()
