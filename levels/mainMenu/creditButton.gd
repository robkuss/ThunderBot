extends Button


const path = "res://levels/CreditScreen/creditScreen.tscn"


func _on_button_up():
	print("credits")
	get_tree().change_scene_to_file(path)
