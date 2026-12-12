extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 140.0
const JUMP_VELOCITY = -400.0

# You were missing this part
const GRAVITY = 500
const WALL_SLIDE_GRAVITY = 150
const WALL_JUMP_PUSH = 2000

# the video i used for this dash system is https://www.youtube.com/shorts/29dZ1eLWbF4
const DASH_SPEED = 1000.0
const DASH_DURATION = .2
const DASH_COOLDOWN = 2

var is_dashing = false
var dash_timer = 0.0
var dash_cooldown_timer = 0.0
var can_dash = true
var dash_direction = 0
var has_air_dashed = false

func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if is_on_floor() or is_on_wall():
		has_air_dashed = false
		can_dash = true
		dash_cooldown_timer = 0.2
	
	if dash_cooldown_timer > 0:
		dash_cooldown_timer -= delta
	elif dash_cooldown_timer <= 0:
		can_dash = true
	
	if is_dashing:
		dash_timer -= delta
		if dash_timer <= 0:
			is_dashing = false
			dash_cooldown_timer = DASH_COOLDOWN
			can_dash = false
		move_and_slide()
		return
	
	var direction = Input.get_axis("left", "right")
	# Attempted to move line 49 & 51 and seems to fix cooldown issue but causes teleportation
	velocity.x = direction * SPEED
	
	if not is_on_floor():
		if is_on_wall() and velocity.y > 0:
			velocity.y += WALL_SLIDE_GRAVITY * delta
		else:
			velocity.y += GRAVITY * delta
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if Input.is_action_just_pressed("jump") and is_on_wall() and not is_on_floor():
		velocity.y = JUMP_VELOCITY
		velocity.x = WALL_JUMP_PUSH * get_wall_normal().x
	
	if Input.is_action_just_pressed("dash") and can_dash:
		if not is_on_floor():
			if has_air_dashed:
				return
			else:
				has_air_dashed = true
		
		is_dashing = true
		dash_timer = DASH_DURATION
		can_dash = false
		
		if direction != 0:
			dash_direction = direction
		else:
			dash_direction = 1
		
		velocity.x = dash_direction * DASH_SPEED
		velocity.y = 0
	
	move_and_slide()


	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# the line below will cause glitches because of the other direction variable
	#var direction := Input.get_axis("move left", "move right")
	
	if direction > 0:
		animated_sprite.flip_h = false
	if direction < 0:
		animated_sprite.flip_h = true
	
	if direction == 0:
		animated_sprite.play("Idle")
	else:
		animated_sprite.play("Moving")
	

	
	
	
	
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
# this was supposed to be in physics process but had to be deleted i keep them here just in case
#	if not is_on_floor():
#		velocity += get_gravity() * delta
# Placed in the above, no clue what it does
