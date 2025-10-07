extends StaticBody2D

class_name DestroyableBlocks

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
var overlapping_ice_bodies_count := 0
var is_on_ice := false

func _ready() -> void:
	animated_sprite_2d.play("idle")
	
func _process(delta: float) -> void:
	if animated_sprite_2d.frame == 28:
		collision_shape_2d.disabled = true
	
	is_on_ice = overlapping_ice_bodies_count != 0
	
	if is_on_ice:
		print("gelo")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D or body is RigidBody2D:
		animated_sprite_2d.play("burn")
		on_player_touch()

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		on_player_leave()

func on_player_touch():
	pass
	
func on_player_leave():
	pass
	

func _on_animated_sprite_2d_animation_finished() -> void:
	queue_free()
