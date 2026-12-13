extends Area2D
<<<<<<< HEAD
@onready var player: CharacterBody2D = $Player

func _on_body_entered(_body: Node2D) -> void:
	player.refresh()
	queue_free()
=======

@onready var player: CharacterBody2D = $"../Player"
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var timer: Timer = $Timer

func _on_body_entered(_body: Node2D) -> void:
	player.refresh()
	timer.start()


func _on_timer_timeout() -> void:
	timer
>>>>>>> 8e90771b1238aad77b2c6018d39d1bb72c2d4a00
