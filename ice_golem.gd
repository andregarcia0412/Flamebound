extends CharacterBody2D

class_name IceGolem
signal hit_player

var speed := 15
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var health := 10
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var player = get_node("/root/Main/Torchbearer")
var direction := -1
@onready var area_2d_2: Area2D = $Area2D2
@onready var collision_shape_2d: CollisionShape2D = $Area2D2/CollisionShape2D
var can_change_direction := true

func _ready() -> void:
	animated_sprite_2d.play("walk")

func _physics_process(delta: float) -> void:
	if can_change_direction:
		direction = sign(player.position.x - position.x)
		
	if direction > 0:
		animated_sprite_2d.flip_h = true
		area_2d_2.scale.x = -1
		
	elif direction < 0:
		animated_sprite_2d.flip_h = false
		area_2d_2.scale.x = 1
	
	if not is_on_floor():
		velocity.y += gravity * delta
	
	if is_on_floor():
		velocity.y = 0
	
	if health > 0 and animated_sprite_2d.animation != "attack_1":
		velocity.x = speed * direction
	else:
		velocity.x = 0
		
	if animated_sprite_2d.animation == "attack_1" and animated_sprite_2d.frame == 6:
		collision_shape_2d.disabled = false
	elif animated_sprite_2d.animation == "attack_1" and animated_sprite_2d.frame == 9:
		collision_shape_2d.disabled = true
	
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is RigidBody2D:
		health -= 1
		$ProgressBar.value = health
		if health == 0:
			$HitTimer.stop()
			animated_sprite_2d.stop()
			set_collision_layer_value(2, false)
			set_collision_mask_value(1, false)
			animated_sprite_2d.play("death")
			can_change_direction = false


func _on_hit_timer_timeout() -> void:
	animated_sprite_2d.play("attack_1")


func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "attack_1":
		animated_sprite_2d.play("walk")
	
	if animated_sprite_2d.animation == "death":
		pass


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		emit_signal("hit_player")
