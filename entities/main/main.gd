extends Node

var audio

# Called when the node enters the scene tree for the first time.
func _ready():
	audio = $AudioStreamPlayer2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if (!audio.playing):
		audio.play()
