extends CharacterBody2D

@onready var dash: Timer = $dash
@onready var dashcd: Timer = $dashcd
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

const JUMP_VELOCITY = -500.0

var SPEED = 300.0
var dashav = true

func _physics_process(delta: float) -> void:
	
	var direction = Input.get_axis("left", "right")
	velocity.x = direction * SPEED
	
	if not is_on_floor():
		velocity += get_gravity() * delta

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
		
	if Input.is_action_just_pressed("dash"):
		if dashav == true:
			$dash.start()
			SPEED *= 5
			velocity.x = direction * SPEED
			clamp(direction, direction, direction) 
			dashav = false
			

	move_and_slide()

func _on_dash_timeout() -> void:
	$dashcd.start()
	var direction := Input.get_axis("left", "right")
	SPEED = 300.0
	velocity.x = direction * SPEED
	clamp(direction, -1, 1)

func _on_dashcd_timeout() -> void:
	dashav = true
