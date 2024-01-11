extends Node2D

var player: CharacterBody2D
var timer: Timer
var RayCast: RayCast2D
var lightningCooldown : float = 5.0
var lightningWarning: float = 1.5
var lightningTimeToStrike: float = 0.5
var canStrike: bool = false
var followsPlayer: bool = false
var willSrikte: bool = false
var onCooldown: bool = false
var playerHasUmbrella: bool = true
var duration: float = 0.2

var lightningSprite: Sprite2D
var warningSprite: Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready():
	player = $"../player"
	warningSprite = $warning_sprite
	lightningSprite = $lightning_sprite
	RayCast = $Area2D/CollisionShape2D/RayCast2D
	timer = $Timer
	RayCast.add_exception(player)
	timer.timeout.connect(handleTimeOut)
	timer.start(5.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	print(timer.time_left)
		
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
		willSrikte = false
		var x = (position.distance_to(RayCast.get_collision_point()))
		position.y = -256#position.y - x - RayCast.target_position.y
		lightningSprite.visible = true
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
		warningSprite.visible = false
		willSrikte = true
		timer.start(lightningTimeToStrike)
		
	
	
	
		
func lightningPrep():
	timer.start(lightningWarning)
	warningSprite.visible = true
	followsPlayer = true
