extends Button
const path = "res://levels/Levels/Level1.tscn"

func _on_button_up():
	print("start")
	get_tree().change_scene_to_file(path)
