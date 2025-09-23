extends AnimatedSprite2D

func _on_torchbearer_on_player_jump() -> void:
	visible = true
	if Global.is_big:
		play("big_jump_fx")
		position = $"../Torchbearer".position + Vector2(0, 15)
	if not Global.is_big:
		play("small_jump_fx")
		position = $"../Torchbearer".position + Vector2(0, 10)
		



func _on_animation_finished() -> void:
	pass
