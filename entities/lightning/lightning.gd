extends Node2D

var lightningCloudScene = preload("res://entities/lightningCloud/lightningCloud.tscn")

var player: CharacterBody2D
var cloud: Area2D
var timer: Timer
var RayCast: RayCast2D
var lightningCooldown : float = 5.0
var lightningWarning: float = 0.5
var lightningTimeToStrike: float = 0.25
var canStrike: bool = false
var followsPlayer: bool = false
var willSrikte: bool = false
var onCooldown: bool = false
var playerHasUmbrella: bool = true
var duration: float = 0.2

var playerInHitBox: bool = false
var cloudInHitBox: bool = false

var lightningSprite: Sprite2D
var warningSprite: Sprite2D

signal _hit_by_lightning

# Called when the node enters the scene tree for the first time.
func _ready():
	scale = Vector2(2.0 , 3.0)
	player = $"../player"
	warningSprite = $warning_sprite
	lightningSprite = $lightning_sprite
	RayCast = $Area2D/CollisionShape2D/RayCast2D
	timer = $Timer
	_hit_by_lightning.connect(player.lightningStrike)
	RayCast.add_exception(player)
	timer.timeout.connect(handleTimeOut)
	timer.start(5.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#print(timer.time_left)
	print(scale, $lightning_sprite.scale)
	playerHasUmbrella = true if player.umbrella_state == 3 else false
	#print(playerHasUmbrella)
	#print(player.umbrella_state)
	if canStrike && !followsPlayer:
		if randi_range(0, 10) == 1:
			canStrike = false
			lightningPrep()
	if lightningSprite.visible == false && (followsPlayer || playerHasUmbrella) :
		position = player.position
		
func handleTimeOut():
	#print("time out")
	
	if willSrikte:
		#print("got here")
		warningSprite.visible = false
		willSrikte = false
		var x = (position.distance_to(RayCast.get_collision_point()))
		position.y = RayCast.get_collision_point().y - scale.y * $lightning_sprite.scale.y / 2#170.25 * 1.5#position.y - x - RayCast.target_position.y
		lightningSprite.visible = true
		$LightningStrikeSound.play()
		if playerInHitBox:
			player.lightningStrike()
		if cloudInHitBox && cloud:
			var lightningCloud = lightningCloudScene.instantiate()
			cloud.get_parent().add_child(lightningCloud)
			lightningCloud.position = cloud.position
			cloud.queue_free()
		timer.start(duration)
		onCooldown = true
		
	elif onCooldown:
		lightningSprite.visible = false
		timer.start(lightningCooldown)
		onCooldown = false
		
	elif !canStrike && !followsPlayer:
		timer.stop()
		canStrike = true
	
	elif followsPlayer:
		followsPlayer = false
		#warningSprite.visible = false
		willSrikte = true
		timer.start(lightningTimeToStrike)
		
	
	
	
		
func lightningPrep():
	timer.start(lightningWarning)
	warningSprite.visible = true
	$LightningWarningSound.play()
	followsPlayer = true


func _on_area_2d_body_entered(body):
	if body is CharacterBody2D:
		playerInHitBox = true
		#_hit_by_lightning.emit()
		#print("drin")
		#player.lightningStrike()


func _on_area_2d_body_exited(body):
	if body is CharacterBody2D:
		playerInHitBox = false
		#print("raus")


func _on_area_2d_area_entered(area):
	if area.name.contains("cryingCloud") || area.name.contains("sleepingCloud"):
		cloud = area
		cloudInHitBox = true


func _on_area_2d_area_exited(area):
	if area.name.contains("cryingCloud") || area.name.contains("sleepingCloud"):
		cloud = null
		cloudInHitBox = false
