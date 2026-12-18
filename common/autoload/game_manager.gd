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
	WaveManager.wave_beat.connect(_on_wave_beat)

func create_bullet(spawn_pos: Vector2) -> void:
	var bullet := factory.create_bullet()
	add_entity(bullet)
	bullet.global_position = spawn_pos

func add_entity(node: Node) -> void:
	entity_parent.call_deferred("add_child", node)

func get_random_floor_space() -> Vector2:
	var from: Vector2 = get_random_screen_space()
	var to: Vector2 = Vector2(from.x, from.y +2000)
	var query: PhysicsRayQueryParameters2D = PhysicsRayQueryParameters2D.create(from, to)
	query.collision_mask = 1 << 0  # layer 3 only
	var hit: Dictionary = stage_parent.get_world_2d().direct_space_state.intersect_ray(query)
	if not hit.is_empty():
		return hit["position"] as Vector2
	_print("Raycast failed, hit.is_empty() returned true")
	return Vector2.ZERO
	

func get_random_screen_space() -> Vector2:
	var random := Vector2(randf_range(0, get_viewport().get_visible_rect().size.x), randf_range(0, get_viewport().get_visible_rect().size.y))
	#_print(str(random))
	return random


func _on_wave_beat() -> void:
	current_difficulty += 1
	await get_tree().create_timer(1).timeout
	WaveManager.create_wave(current_difficulty)
