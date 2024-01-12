extends Button

func _on_button_up():
	get_tree().paused = false
	print("start")
	Global.wrenches = 0
	var path = Global.get_current_level()
	get_tree().change_scene_to_file(path)
