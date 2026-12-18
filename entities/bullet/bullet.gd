class_name Bullet
extends Node2D

@export var stat_component: StatComponent
@export var hitbox_component_2d: HitboxComponent2D
@export var pooled_object_2d: PooledObject2D

var _move_speed: float = 20
func _ready() -> void:
	_move_speed = stat_component.stats.move_speed
	hitbox_component_2d.area_entered.connect(_on_area_entered)
	pooled_object_2d.returned_to_pool.connect(_return_to_pool_logic)
	pooled_object_2d.retrieved_from_pool.connect(_retrieved_from_pool_logic)

func _physics_process(delta: float) -> void:
	translate(Vector2.UP * delta * _move_speed)


func _on_area_entered(_area: Area2D) -> void:
	pooled_object_2d.return_to_pool()


func _return_to_pool_logic() -> void:
	hitbox_component_2d.active = false
	position = Vector2.ZERO

func _retrieved_from_pool_logic() -> void:
	await tree_entered
	await get_tree().process_frame
	hitbox_component_2d.active = true
