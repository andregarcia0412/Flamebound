extends CharacterBody2D

class_name Player

@export_group("Movement")
@export var speed := 200.0
@export var jump_velocity = -400

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
signal on_player_jump

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
var big_collision = preload("res://Hitboxes/big_collisiontres.tres")
var small_collision = preload("res://Hitboxes/small_collisiontres.tres")
var initial_collision_position: Vector2
var transforming := false
var can_transform := false
var overlapping_bodies_count := 0
@onready var area_2d: Area2D = $Area2D
var is_appearing := true
var total_particles := 0
var lifes := 3
@onready var label_particles: Label = $Hud/HBoxContainer2/Label
@onready var label_time: Label = $Hud/Label
@onready var timer_game_over: Timer = $Hud/Timer
@onready var label_lifes: Label = $Hud/HBoxContainer/Label


func _ready() -> void:
	initial_collision_position = collision_shape_2d.position
	$AudioStreamPlayer2D.play()
	$AnimatedSprite2D.play("appear")
	can_transform = false

func _physics_process(delta: float) -> void:
	label_time.text = "Time: " + str(int(timer_game_over.time_left))
	
	if not $AudioStreamPlayer2D3.playing:
		$AudioStreamPlayer2D3.play()
	
	if position.y >= 1500 or lifes == 0:
		on_player_death()
	
	if is_appearing:
		velocity.x = 0
		speed = 0
	
	if not is_on_floor():
		velocity.y += gravity * delta
		
	if is_on_floor():
		velocity.y = 0
		
	if Input.is_action_just_pressed("up") and is_on_floor():
		$AudioStreamPlayer2D4.play()
		velocity.y = jump_velocity
		emit_signal("on_player_jump")
		
	if Input.is_action_just_released("up"):
		velocity.y *= 0.5
		
	var direction = Input.get_axis("left", "right")
	
	if direction:
		velocity.x = lerp(velocity.x, speed * direction, Global.run_speed_damping * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, speed * delta)
		
	if not transforming and not is_appearing:
		$AnimatedSprite2D.trigger_animation(velocity, direction)
	
	if Input.is_action_just_pressed("small-big") and can_transform:
		collision_shape_2d.position = initial_collision_position
		Global.is_big = not Global.is_big
		transforming = true
		var light_tween = get_tree().create_tween()
		if Global.is_big:
			light_tween.tween_property($PointLight2D, "texture_scale", 0.6, 0.2)
			$AnimatedSprite2D.play("small_to_big")
			var grow_tween = get_tree().create_tween()
			grow_tween.tween_property(self, "position", position + Vector2(0,-7), 0.03)
			collision_shape_2d.set_deferred("shape", big_collision)
			collision_shape_2d.set_deferred("position", Vector2(0,6))
			$AnimatedSprite2D.position = collision_shape_2d.position + Vector2(0,0)
		else:
			light_tween.tween_property($PointLight2D, "texture_scale", 0.3, 0.2)
			$AnimatedSprite2D.play("big_to_small")
			collision_shape_2d.set_deferred("shape", small_collision)
			collision_shape_2d.set_deferred("position", Vector2(0,5))
			$Area2D.set_deferred("position", collision_shape_2d.position)
			$AnimatedSprite2D.position = collision_shape_2d.position + Vector2(0,-5)
			
			
			
			
	if not is_appearing:
		can_transform = overlapping_bodies_count == 0
	move_and_slide()


func _on_animated_sprite_2d_animation_finished() -> void:
	if $AnimatedSprite2D.animation == "small_to_big" or $AnimatedSprite2D.animation == "big_to_small":
		transforming = false
		if not Global.is_big:
			$AnimatedSprite2D.position = collision_shape_2d.position + Vector2(0,-2)
	if $AnimatedSprite2D.animation == "appear":
		is_appearing = false
		speed = 200
		can_transform = true
	if $AnimatedSprite2D.animation == "death":
		get_tree().change_scene_to_file("res://Scenes/game_over.tscn")
		


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is StaticBody2D and not Global.is_big or body.name == "Collision_Walls":
		overlapping_bodies_count += 1


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is StaticBody2D or body.name == "Collision_Walls":
		overlapping_bodies_count -= 1


func _on_ice_golem_hit_player() -> void:
	lifes -= 1
	label_lifes.text = "x " + str(lifes)
	
func on_player_death():
	if(not is_appearing):
		is_appearing = true
		$AnimatedSprite2D.play("death")
		speed = 0
	
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area is Fire_Particle:
		$AudioStreamPlayer2D2.play()
		total_particles += 1
		label_particles.text = str(total_particles)
