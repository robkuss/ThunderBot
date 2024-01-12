extends MarginContainer


# Called when the node enters the scene tree for the first time.
func _ready():
	var i = 0
	for path in Global.level_paths:
		i += 1
		var button = load("res://levels/mainMenu/button.tscn")
		var instance:Button = button.instantiate()
		instance.text = "Level " + str(i)
		var button_func = func():
			get_tree().change_scene_to_file(path)
		instance.button_up.connect(button_func)
		$VBoxContainer.add_child(instance)
