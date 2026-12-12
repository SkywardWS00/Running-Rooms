extends CharacterBody2D

@onready var dash: Timer = $dash
@onready var dashcd: Timer = $dashcd
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

const JUMP_VELOCITY = -500.0

var SPEED = 300.0
var dashav = true
var jump = 0

func _physics_process(delta: float) -> void:
	
	var direction = Input.get_axis("left", "right")
	velocity.x = direction * SPEED
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		animated_sprite.play("Jump")
	
	# Resets jump counter
	if is_on_floor():
		jump = 0
		if direction == 0:
			animated_sprite.play("Idle")
		if direction != 0:
			animated_sprite.play("Moving")

	# Handles jump.
	
	if Input.is_action_just_pressed("jump"):
		#manager.jump()
		if jump == 0 and is_on_floor:
			velocity.y = JUMP_VELOCITY
			jump += 1
		if jump == 2:
			velocity.y = JUMP_VELOCITY
			jump += 1
		elif jump == 1 or jump == 3:
			pass
	# Avatar flip
	if direction > 0:
		animated_sprite.flip_h = false
	if direction < 0:
		animated_sprite.flip_h = true
	
	# Dash
	if Input.is_action_just_pressed("dash"):
		if dashav == true:
			$dash.start()
			SPEED *= 5
			velocity.x = direction * SPEED
			dashav = false
			
	# Temp, for testing multijump
	if Input.is_action_just_pressed("refresh"):
		jump += 1


	move_and_slide()
# Dash end
func _on_dash_timeout() -> void:
	$dashcd.start()
	var direction := Input.get_axis("left", "right")
	SPEED = 300.0
	velocity.x = direction * SPEED
# Resets dashcd
func _on_dashcd_timeout() -> void:
	dashav = true
