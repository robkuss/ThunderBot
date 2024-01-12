extends Node

var outsideSprite = [Rect2(  0, 0, 128, 128), 
					 Rect2(128, 0, 128, 128), 
					 Rect2(256, 0, 128, 128),
					 Rect2(384, 0, 128, 128)]
					
var insideSprite  = [Rect2(  0, 0, 128, 128),
					 Rect2(128, 0, 128, 128)]
					
func _process(delta):
	$Outside.region_rect = outsideSprite[Global.wrenches]
	if (Global.wrenches < 3):
		$Inside.region_rect = insideSprite[0]
	else:
		$Inside.region_rect = insideSprite[1]

func _on_player_interaction(body):
	if body.name == "player" && Global.wrenches == 3:
		body.repairShop()
		Global.change_level()
		get_tree().change_scene_to_file("res://levels/NextLevelMenu/nextLevelMenu.tscn")
	
