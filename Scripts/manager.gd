extends CharacterBody2D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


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
	

	# Handles jump.
	if Input.is_action_just_pressed("jump"):
		if jump == 0 and is_on_floor:
			velocity.y = JUMP_VELOCITY
			jump += 1
		if jump == 2:
			velocity.y = JUMP_VELOCITY
			jump += 1
		elif jump == 1 or jump == 3:
			pass
	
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
