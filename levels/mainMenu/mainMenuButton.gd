extends Button
const path = "res://levels/mainMenu/mainMenu.tscn"

func _on_button_up():
	print("mainMenu")
	get_tree().paused = false
	get_tree().change_scene_to_file(path)
