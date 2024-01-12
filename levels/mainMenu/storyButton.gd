extends Node
const path = "res://levels/StoryScreen/storyScene.tscn"
func _on_button_up():
		get_tree().change_scene_to_file(path)
