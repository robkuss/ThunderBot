extends Button

var path = "res://levels/CreditScene/creditScreen.tscn"
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func _on_button_up():
	print("credits")
	get_tree().change_scene_to_file(path)
