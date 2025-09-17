extends CharacterBody2D

@export_group("Movement")
@export var speed := 200.0
@export var run_speed_damping := 1.5
@export var jump_velocity = -400

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
signal on_player_jump

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
var big_collision = preload("res://Hitboxes/big_collisiontres.tres")
var small_collision = preload("res://Hitboxes/small_collisiontres.tres")
var initial_collision_position: Vector2
var transforming := false

func _ready() -> void:
	initial_collision_position = collision_shape_2d.position

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
		
	if is_on_floor():
		velocity.y = 0
		
	if Input.is_action_just_pressed("up") and is_on_floor():
		velocity.y = jump_velocity
		emit_signal("on_player_jump")
		
	if Input.is_action_just_released("up"):
		velocity.y *= 0.5
		
	var direction = Input.get_axis("left", "right")
	
	if direction:
		velocity.x = lerp(velocity.x, speed * direction, run_speed_damping * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, speed * delta)
		
	if not transforming:
		$AnimatedSprite2D.trigger_animation(velocity, direction)
	
	if Input.is_action_just_pressed("small-big"):
		collision_shape_2d.position = initial_collision_position
		Global.is_big = not Global.is_big
		transforming = true
		if Global.is_big:
			$AnimatedSprite2D.play("small_to_big")
			var grow_tween = get_tree().create_tween()
			grow_tween.tween_property(self, "position", position + Vector2(0,-7), 0.03)
			collision_shape_2d.set_deferred("shape", big_collision)
			collision_shape_2d.set_deferred("position", Vector2(0,6))
		else:
			$AnimatedSprite2D.play("big_to_small")
			collision_shape_2d.set_deferred("shape", small_collision)
			collision_shape_2d.set_deferred("position", Vector2(0,5))
			
		$AnimatedSprite2D.position = collision_shape_2d.position + Vector2(0,0)
		
		
		
	move_and_slide()


func _on_animated_sprite_2d_animation_finished() -> void:
	if $AnimatedSprite2D.animation == "small_to_big" or $AnimatedSprite2D.animation == "big_to_small":
		transforming = false
		
		
			
			
