extends CharacterBody2D

# Physics constants
const SPEED = 280.0
const JUMP_VELOCITY = -450.0
# Health constants
const MAX_HEALTH = 100
const HEALTH_REDUCEMENT = 0.05
const HEALTH_RECOVERY = 10
# EFfect constants
const UMBRELLA_DURATION = 5000
const CRYING_CLOUD_CORROSION = 20
const SLEEPING_CLOUD_SLOWDOWN = 0.1
const SLEEPING_CLOUD_DRAGDOWN = 0.2
const EFFECT_DURATION_SEC = 1
const LIGHTNING_DAMAGE = 30

const COYOTE_TIME = 0.1

const DEATH_HEIGHT = 400
# 0 = no umbrella, 1 = umbrella, 2 = worn umbrella, 3 = broken umbrella, 4 = conductive umbrella
var umbrella_state = 0
var umbrella_pickup_time
var health = MAX_HEALTH
var current_health_reducement = HEALTH_REDUCEMENT
var current_speed = SPEED
var current_jump_velocity = JUMP_VELOCITY
var coyote

var sprite = [Rect2( 0, 0, 32, 32),
			  Rect2(32, 0, 32, 32),
			  Rect2(64, 0, 32, 32),
			  Rect2(96, 0, 32, 32)]

var isGameOver = false

var umbrella_sprite = [Rect2(0,0,0,0),Rect2(16,16,64,64),Rect2(102,0,76,96),Rect2(194,0,76,96)]

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimatedSprite2D.play("idle")


func _physics_process(delta):
	if (!$RainSound.playing):
		$RainSound.play()
		
	$Camera2D/WrenchScore.region_rect = sprite[Global.wrenches]
	
	# Reduce health / update Umbrella state
	handle_corrosion()
	
	# Update Umbrella Sprite
	if umbrella_state < 4:
		$AnimatedSprite2D/Umbrella.region_rect = umbrella_sprite[umbrella_state]

	# Dead
	if (health <= 0 && !isGameOver) || (position.y > DEATH_HEIGHT):
		die()
	
	handle_movement(delta)
	if Input.is_action_just_pressed("ui_cancel"):
		if !get_tree().paused:
			var menu = load("res://levels/PauseMenu/pauseMenu.tscn")
			var instance = menu.instantiate()
			add_child(instance)
			get_tree().paused = true
	
	$Camera2D/Rust.modulate = Color(1,1,1, (1-(health / MAX_HEALTH)))
	
	#sadge
	#$AnimatedSprite2D.modulate = Color(1-(87.0/255 *(1-(health / MAX_HEALTH))), 1-( 247.0/255 *(1-(health / MAX_HEALTH))), 1-(255.0/255*(1-(health / MAX_HEALTH))))
	


func handle_corrosion():
	if umbrella_state == 0 or umbrella_state >= 3:
		health -= current_health_reducement
	else:
		var umbrella_time_elapsed = Time.get_ticks_msec() - umbrella_pickup_time
		if umbrella_time_elapsed > UMBRELLA_DURATION * 0.8:
			#change from fresh umbrella to worn umbrella
			if umbrella_state == 1:
				umbrella_state = 2
			#change to broken umbrella
			elif umbrella_time_elapsed > UMBRELLA_DURATION:
				#change to conductive umbrella if another second has passed
				if umbrella_time_elapsed > UMBRELLA_DURATION + 1000:
					$UmbrellaWarningSound.play()
					umbrella_state = 4
				else:
					umbrella_state = 3


func handle_movement(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta * (1 if velocity.y < 0 else (0.5 if umbrella_state == 1 else (0.75 if umbrella_state == 2 else 1)))
	else:
		coyote = true
		$CoyoteTimer.start(COYOTE_TIME)

	# Handle Jump.
	if Input.is_action_just_pressed("ui_accept"):
		#trying to jump while holding a broken umbrella will get rid of the umbrella instead
		if umbrella_state >= 3:
			toss_umbrella()
		if is_on_floor() or coyote:
			velocity.y = current_jump_velocity
			coyote = false
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * current_speed
		if Input.is_action_pressed("ui_left"):
			$AnimatedSprite2D.flip_h = true
			$AnimatedSprite2D/Umbrella.flip_h = true
			$AnimatedSprite2D/Umbrella.position.x = 5
		elif Input.is_action_pressed("ui_right"):
			$AnimatedSprite2D.flip_h = false
			$AnimatedSprite2D/Umbrella.flip_h = false
			$AnimatedSprite2D/Umbrella.position.x = -5
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func receive_umbrella():
	if umbrella_state == 0:
		umbrella_state = 1
		$UmbrellaCollectSound.play()
		$UmbrellaCarrySound.play()
		umbrella_pickup_time = Time.get_ticks_msec()
		return true
	return false

func toss_umbrella():
	umbrella_state = 0

func collect_wrench():
	health = min(MAX_HEALTH, health + HEALTH_RECOVERY)
	Global.wrenches = Global.wrenches + 1
	$PowerUpSound.play()


func corrosion():
	current_health_reducement = HEALTH_REDUCEMENT * CRYING_CLOUD_CORROSION


func cureCorrosion():
	current_health_reducement = HEALTH_REDUCEMENT


func shock():
	current_speed = 0
	current_jump_velocity = 0
	$AnimatedSprite2D.play("shocked")
	$StunTimer.start(EFFECT_DURATION_SEC)


func slowdown():
	current_speed = SPEED * SLEEPING_CLOUD_SLOWDOWN
	current_jump_velocity = JUMP_VELOCITY * SLEEPING_CLOUD_DRAGDOWN


func lightningStrike():
	shock()
	$"../light_flash_effect".position = position - (get_viewport().size / 2 as Vector2)
	$"../light_flash_effect/ColorRect/AnimationPlayer".play("light_fade")
	health -= LIGHTNING_DAMAGE
	umbrella_state = 0


func cureMovement():
	current_speed = SPEED
	current_jump_velocity = JUMP_VELOCITY
	$AnimatedSprite2D.play("idle")


func die():
	isGameOver = true
	get_tree().change_scene_to_file("res://levels/DeathScreen/deathScreen.tscn")
	print("Robothor died")


func _on_coyote_timer_timeout():
	coyote = false
