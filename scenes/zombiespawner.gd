
extends Node2D

const ZOMBIE_SCENE = preload("res://scenes/zombie.tscn")

@export var spawn_interval: float = 5.0
@export var spawn_distance: float = 500.0
@export var max_zombies: int = 20

var player: Node2D

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	spawn_zombies()


func spawn_zombies() -> void:
	while true:
		if player != null and get_tree().get_nodes_in_group("zombies").size() < max_zombies:
			var zombie = ZOMBIE_SCENE.instantiate()
			var angle = randf() * TAU
			var direction = Vector2.RIGHT.rotated(angle)

			get_tree().current_scene.add_child(zombie)
			zombie.global_position = player.global_position + direction * spawn_distance

		await get_tree().create_timer(spawn_interval).timeout
