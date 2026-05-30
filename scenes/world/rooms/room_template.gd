extends Node3D

func _ready():
	spawn_player()

func spawn_player():
	get_tree().get_first_node_in_group("player").global_position = $player_spawn.global_position

func switch_room(): pass
