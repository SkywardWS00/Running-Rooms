extends Area2D
@onready var player: CharacterBody2D = $Player
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var timer: Timer = $Timer

func _on_body_entered(_body: Node2D) -> void:
	player.refresh()
	queue_free()
	timer.start()

func _on_timer_timeout() -> void:
	timer
