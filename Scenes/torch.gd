extends StaticBody2D


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D or body is RigidBody2D:
		$AnimatedSprite2D.play("lit")


func _on_animated_sprite_2d_animation_changed() -> void:
	$PointLight2D.visible = true
