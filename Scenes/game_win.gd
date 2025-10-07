extends Control

func _on_play_again_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")

func _on_title_screen_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
