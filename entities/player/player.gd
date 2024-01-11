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

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	# Reduce health
	if !has_umbrella:
		health -= HEALTH_REDUCEMENT
	
	# Dead
	if health <= 0:
		#queue_free()
		#print("Robothor died")
		pass
	
	handle_movement(delta)
	
func handle_movement(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle Jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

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
