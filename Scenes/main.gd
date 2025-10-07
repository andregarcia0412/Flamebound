extends Node

var projectile_scene = preload("res://Scenes/projectile.tscn")
@onready var torchbearer: CharacterBody2D = $Torchbearer
var can_shoot = true

func _ready() -> void:
	$CanvasModulate.visible = true
	
func _process(delta: float) -> void:
		if $Torchbearer/AnimatedSprite2D.animation == "appear" or $Torchbearer/AnimatedSprite2D.animation == "death":
			can_shoot = false
	
		if Input.is_action_just_pressed("shoot"):
			if can_shoot:
				can_shoot = false
				var direction = Input.get_axis("left", "right")
				var projectile = projectile_scene.instantiate()
				if Global.is_big:
					projectile.position = Vector2(torchbearer.position.x + 2, torchbearer.position.y + 3)
				else:
					projectile.position = Vector2(torchbearer.position.x + 2, torchbearer.position.y + 6)
				add_child(projectile)
				if torchbearer.get_child(0).scale.x > 0:
					projectile.get_child(0).flip_h = false
				else:
					projectile.get_child(0).flip_h = true
				
				projectile.linear_velocity = Vector2(300 * torchbearer.get_child(0).scale.x ,0)


func _on_shoot_timer_timeout() -> void:
	can_shoot = true


func _on_dungeon_end_body_entered(body: Node2D) -> void:
	if body is Player:
		$Torchbearer/PointLight2D.visible = false
		$CanvasModulate.visible = false


func _on_game_end_body_exited(body: Node2D) -> void:
	if body is Player:
		get_tree().change_scene_to_file("res://Scenes/game_win.tscn")
