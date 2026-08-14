extends Area2D

@onready var timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	print("you died!")
	body.is_dead = true
	Engine.time_scale = 0.5
	body.get_node("AnimatedSprite2D").play("died")
	timer.start()
	body.is_dead = true


func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
