extends CharacterBody2D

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


	# Avatar flip
	if direction > 0:
		animated_sprite.flip_h = false
	if direction < 0:
		animated_sprite.flip_h = true
	
	
			
	# Temp, for testing multijump
	if Input.is_action_just_pressed("refresh"):
		jump += 1


	move_and_slide()
