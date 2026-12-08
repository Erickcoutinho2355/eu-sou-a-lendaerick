extends CharacterBody2D

const BULLET_SCENE = preload("res://scenes/bullet.tscn")

@export var fire_rate: float = 0.3

var can_shoot: bool = true

@export var speed: float = 120.0

@export var max_health: int = 100
var health: int = 100

@onready var health_bar: ProgressBar = get_tree().current_scene.get_node("HUD/HealthBar")
func _ready() -> void:
	health_bar.max_value = max_health
	health_bar.value = health
func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = dir * speed
	move_and_slide()
	
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			shoot()


func shoot() -> void:
	if not can_shoot:
		return

	can_shoot = false

	var bullet = BULLET_SCENE.instantiate()
	var direction = (get_global_mouse_position() - $GunPoint.global_position).normalized()

	get_tree().current_scene.add_child(bullet)

	bullet.global_position = $GunPoint.global_position
	bullet.direction = direction

	await get_tree().create_timer(fire_rate).timeout
	can_shoot = true
	

func take_damage(amount: int) -> void:
	health -= amount
	health = max(health, 0)
	health_bar.value = health

	print("Vida do jogador: ", health)

	if health <= 0:
		die()


func die() -> void:
	get_tree().call_deferred("change_scene_to_file", "res://scenes/game_over.tscn")
