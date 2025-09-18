extends AnimatedSprite2D

var jump := false

func trigger_animation(velocity: Vector2, direction: int):
	if direction != 0 and not jump:
		scale.x = direction
	
	if get_parent().is_on_floor():
		jump = false
		
	if not get_parent().is_on_floor() and velocity.y < 0:
		if Global.is_big:
			play("big_jump")
		else:
			play("small_jump")
		jump = true
	elif not get_parent().is_on_floor() and velocity.y > 0:
		if animation != "big_air_up" || animation != "small_air_up":
			if Global.is_big:
				play("big_air_up")
			else:
				play("small_air_up")
	elif sign(velocity.x) != sign(direction) and velocity.x != 0 and direction != 0:
		pass
	elif velocity.x != 0:
		if Global.is_big:
			play("big_run")
		else:
			play("small_run")
	else:
		if Global.is_big:
			play("big_idle")
		else:
			play("small_idle")
		
