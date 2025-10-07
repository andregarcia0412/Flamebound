extends DestroyableBlocks

class_name WoodTile
var is_burning := false

func on_player_touch():
	$AudioStreamPlayer2D.play()

func on_player_leave():
	pass
