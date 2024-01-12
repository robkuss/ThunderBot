extends Node

var wrenches = 0

var level = 0
var level_paths = [
	"res://levels/Levels/Level0.tscn",
	"res://levels/Levels/Level1.tscn",
	"res://levels/Levels/Level2.tscn",
	"res://levels/Levels/Level3.tscn",
	"res://levels/Levels/Level4.tscn",
]
func get_current_level():
	return level_paths[level]
func change_level():
	if level < level_paths.size()-1:
		level += 1
	else:
		level = 0
	
