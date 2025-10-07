extends RigidBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var point_light_2d: PointLight2D = $PointLight2D

func _ready() -> void:
	$AudioStreamPlayer2D.play()
	contact_monitor = true
	max_contacts_reported = 3
	connect("body_entered", Callable(self, "_on_body_entered"))
	if Global.is_big:
		animated_sprite_2d.play("fireball_big")
		point_light_2d.texture_scale = 0.2
	else:
		animated_sprite_2d.play("fireball_small")
		point_light_2d.texture_scale = 0.1


func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	animated_sprite_2d.play("fireball_fade")
	
	
func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "fireball_fade" or animated_sprite_2d.animation == "fireball_big_impact" or animated_sprite_2d.animation == "fireball_small_impact":
		queue_free()



func _on_body_entered(body: Node) -> void:
	if body is StaticBody2D or TileMapLayer:
		linear_velocity = Vector2.ZERO
		angular_velocity = 0.0
		sleeping = true
		if Global.is_big:
			animated_sprite_2d.play("fireball_big_impact")
		else:
			animated_sprite_2d.play("fireball_small_impact")
