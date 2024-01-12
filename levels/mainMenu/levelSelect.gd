extends Button


# Called when the node enters the scene tree for the first time.

const path = "res://levels/LevelSelect/levelSelect.tscn"

func _on_button_up():
	get_tree().change_scene_to_file(path)
