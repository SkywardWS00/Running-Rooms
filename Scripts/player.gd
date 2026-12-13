extends CharacterBody2D

@onready var dash: Timer = $dash
@onready var dashcd: Timer = $dashcd
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var manager: Node = %manager

const JUMP_VELOCITY = -500.0

var SPEED = 300.0
var dashav = true
var dashanim = false
var jump = 0
var direction = Input.get_axis("left", "right")


func _physics_process(delta: float) -> void:
	
	var direction = Input.get_axis("left", "right")
	velocity.x = direction * SPEED
	
	if Input.is_action_just_pressed("jump"):
		if jump == 0 and is_on_floor:
			velocity.y = JUMP_VELOCITY
			jump += 1
		if jump == 2:
			velocity.y = JUMP_VELOCITY
			jump += 1
	
	if not is_on_floor():
		animated_sprite.play("Jump")
		if dashanim == false:
			velocity += get_gravity() * delta
	
	# Resets jump counter
	if is_on_floor():
		jump = 0
		if direction == 0:
			animated_sprite.play("Idle")
		if direction != 0:
			animated_sprite.play("Moving")

	if Input.is_action_just_pressed("dash"):
		if direction != 0:
			if dashav == true:
				$dash.start()
				SPEED *= 5
				velocity.x = direction * SPEED
				dashav = false
				dashanim = true
				
	if dashanim == true:
		animated_sprite.play("Dashing")

	# Avatar flip
	if direction > 0:
		animated_sprite.flip_h = false
	if direction < 0:
		animated_sprite.flip_h = true
		
	move_and_slide()
	
func refresh():
	jump += 1
	dashav = true
	
func _on_dash_timeout() -> void:
	$dashcd.start()
	SPEED = 300.0
	velocity.x = direction * SPEED
	dashanim = false
# Resets dashcd
func _on_dashcd_timeout() -> void:
	dashav = true
