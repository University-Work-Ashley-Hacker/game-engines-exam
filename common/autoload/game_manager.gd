extends Node


@onready var stage_parent: Node2D = $"../Main/Stage"
@onready var entity_parent: Node2D = $"../Main/Entities"

func _print(text: String) -> void:
	print_rich("[b][color=yellow]GameManager: [/color][/b]" + text)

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
