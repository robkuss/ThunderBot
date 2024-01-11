extends Node

# play warning animation before each lightning strike
# TODO: call these functions somewhere
func _before_lightning_strike():
	$LightningWarningSound.play()
	$AnimatedSprite2D.play("default")

func _on_lightning_strike():
	queue_free()
