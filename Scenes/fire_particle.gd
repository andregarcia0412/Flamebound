extends Area2D

class_name Fire_Particle

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		queue_free()
