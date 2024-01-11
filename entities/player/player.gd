extends CharacterBody2D

# Physics constants
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
# Health constants
const MAX_HEALTH = 100
const HEALTH_REDUCEMENT = 0.5
const HEALTH_RECOVERY = 10

var has_umbrella = false
var health = MAX_HEALTH
var current_health_reducement = HEALTH_REDUCEMENT
var current_speed = SPEED
var current_jump_velocity = JUMP_VELOCITY

var isGameOver = false

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimatedSprite2D.play("idle")

func _physics_process(delta):
	if (!isGameOver):
		print(health)
	
	# Reduce health
	if !has_umbrella:
		health -= HEALTH_REDUCEMENT
	
	# Dead
	if health <= 0 && !isGameOver:
		die()
	
	handle_movement(delta)
	
func handle_movement(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle Jump.
	if Input.is_action_just_pressed("ui_accept"):
		#trying to jump while holding a broken umbrella will get rid of the umbrella instead
		if umbrella_state >= 3:
			toss_umbrella()
		elif is_on_floor():
			velocity.y = current_jump_velocity

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func receive_umbrella():
	has_umbrella = true
	
func collect_wrench():
	health = min(MAX_HEALTH, health + HEALTH_RECOVERY)
	$PowerUpSound.play()


func cryingCloud():
	print("increased Corrosion")
	current_health_reducement = INCREASED_CORROSION


func restoreHealthReducement():
	print("restored corrosion")
	current_health_reducement = HEALTH_REDUCEMENT

	
func lightningCloud():
	current_speed = 0
	current_jump_velocity = 0
	$StunTimer.start(EFFECT_DURATION)


func sleepingCloud():
	current_speed = REDUCED_SPEED
	current_jump_velocity = REDUCED_JUMP_VELOCITY


func restoreSpeed():
	current_speed = SPEED
	current_jump_velocity = JUMP_VELOCITY
	
func die():
	#queue_free()
	isGameOver = true
	$DeathSound.play()
	print("Robothor died")
