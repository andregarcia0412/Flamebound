extends DestroyableBlocks

class_name IceTile

func on_player_touch():
	Global.run_speed_damping = 0.3

func on_player_leave():
	Global.run_speed_damping = 1.5
