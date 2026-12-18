class_name TopDownMovementController
extends MovementController

@export_category("Dependencies")
@export var player: Player
@export var stat_component: StatComponent

var _move_speed: float = 20

func _ready() -> void:
	player.motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	_move_speed = stat_component.stats.move_speed

func _on_enable_state_changed(state: bool) -> void:
	if not player: return
	if state:
		player.motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	else:
		player.motion_mode = CharacterBody2D.MOTION_MODE_GROUNDED
		 

func _physics_process(_delta: float) -> void:
	if not enabled: return
	var move_dir: Vector2 = Input.get_vector("left", "right", "up", "down")
	player.velocity = move_dir * _move_speed
	player.move_and_slide()
