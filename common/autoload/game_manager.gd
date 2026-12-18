extends Node


var player: Player

@onready var stage_parent: Node2D = $"../Main/Stage"
@onready var entity_parent: Node2D = $"../Main/Entities"
@onready var factory: InvaderFactory = $"../Main/Management/InvaderFactory"

var current_difficulty: int = 0

func _print(text: String) -> void:
	print_rich("[b][color=yellow]GameManager: [/color][/b]" + text)

func _ready() -> void:
	await get_tree().create_timer(1).timeout
	WaveManager.create_wave()
	WaveManager.start()
	SignalBus.wave_beat.connect(_on_wave_beat)

func create_bullet(spawn_pos: Vector2) -> void:
	var bullet := factory.create_bullet()
	add_entity(bullet)
	bullet.global_position = spawn_pos

func add_entity(node: Node) -> void:
	entity_parent.call_deferred("add_child", node)


func _on_wave_beat() -> void:
	current_difficulty += 1
	await get_tree().create_timer(2).timeout
	WaveManager.create_wave(current_difficulty)
