extends Button
const path = "res://entities/main/main.tscn"

func _on_button_up():
	get_tree().change_scene_to_file(path)
