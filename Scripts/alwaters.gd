extends Area2D

@onready var player: CharacterBody2D = $Player



@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var timer: Timer = $Timer
@onready var alwater: Area2D = $"."


func _on_body_entered(_body: Node2D) -> void:
	player.refresh()
	queue_free()
	timer.start()
	self.visible = false
	alwater.monitoring = false
	alwater.monitorable = false
	alwater.visible = false
	collision_shape_2d.disabled = true
	collision_shape_2d.visible = false
	collision_shape_2d.position = Vector2 (-111111111, 9999999999)

func _on_timer_timeout() -> void:
	timer
	self.visible = true
	alwater.monitoring = true
	alwater.monitorable = true
	alwater.visible = true
	collision_shape_2d.disabled = false
	collision_shape_2d.visible = true
	collision_shape_2d.position = Vector2 (0, 0)
