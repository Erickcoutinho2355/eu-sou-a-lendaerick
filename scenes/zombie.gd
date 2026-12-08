
extends CharacterBody2D

@export var speed: float = 60.0
@export var health: int = 3
@export var damage_interval: float = 1.0
var can_damage: bool = true
var player: Node2D
@export var spawn_distance: float = 500.0
@export var max_zombies: int = 20


func _ready() -> void:
	add_to_group("zombies")
	player = get_tree().get_first_node_in_group("player")
	$DamageArea.body_entered.connect(_on_body_entered)
func _physics_process(_delta: float) -> void:
	if player == null:
		return

	var direction = global_position.direction_to(player.global_position)

	velocity = direction * speed
	move_and_slide()

func take_damage(amount: int) -> void:
	health -= amount

	if health <= 0:
		queue_free()
		


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and can_damage:
		can_damage = false

		while is_instance_valid(body) and $DamageArea.overlaps_body(body):
			body.take_damage(10)
			await get_tree().create_timer(damage_interval).timeout

		can_damage = true
