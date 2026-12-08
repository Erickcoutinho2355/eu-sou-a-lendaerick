extends CharacterBody2D

@export var attack_cooldown: float = 0.35
@export var melee_damage: int = 2
@export var speed: float = 120.0
@export var max_health: int = 100

var can_attack: bool = true
var health: int = 100

@onready var health_bar: ProgressBar = get_tree().current_scene.get_node("HUD/HealthBar")
@onready var facao_area: Area2D = $FacaoArea
# Se você usou AnimatedSprite2D dentro da FacaoArea em vez de Sprite2D, troque a linha abaixo para: $FacaoArea/AnimatedSprite2D
@onready var facao_sprite: Node2D = $FacaoArea/AnimatedSprite2D

func _ready() -> void:
	add_to_group("player")
	health_bar.max_value = max_health
	health_bar.value = health
	facao_sprite.visible = false

func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = dir * speed
	move_and_slide()
	
	# Faz a área e o sprite do facão apontarem sempre para onde o mouse está
	facao_area.look_at(get_global_mouse_position())

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			attack()

func attack() -> void:
	if not can_attack:
		return

	can_attack = false
	facao_sprite.visible = true

	# Aplica dano em todos os zumbis que estiverem dentro da área do corte
	for body in facao_area.get_overlapping_bodies():
		if body.is_in_group("zombies") and body.has_method("take_damage"):
			body.take_damage(melee_damage)

	# Tempo que o facão fica visível na tela durante o golpe
	await get_tree().create_timer(0.15).timeout
	facao_sprite.visible = false

	# Aguarda o restante do tempo de recarga (cooldown) antes de poder golpear de novo
	await get_tree().create_timer(max(attack_cooldown - 0.15, 0.05)).timeout
	can_attack = true

func take_damage(amount: int) -> void:
	health -= amount
	health = max(health, 0)
	health_bar.value = health

	print("Vida do jogador: ", health)

	if health <= 0:
		die()

func die() -> void:
	get_tree().call_deferred("change_scene_to_file", "res://scenes/game_over.tscn")
