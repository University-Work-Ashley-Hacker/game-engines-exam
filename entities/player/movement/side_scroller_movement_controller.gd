class_name SideScrollerMovementController
extends MovementController

signal jump
signal land
signal head_bonk

@export_category("Dependencies")
@export var player: Player
@export var stat_component: StatComponent

var _move_speed: float = 20
var _jump_height: float = 20

var was_grounded: bool
var was_on_ceiling: bool

func _ready() -> void:
	_move_speed = stat_component.stats.move_speed
	_jump_height = stat_component.stats.jump_height

func _on_enable_state_changed(state: bool) -> void:
	if not player: return
	if state:
		player.motion_mode = CharacterBody2D.MOTION_MODE_GROUNDED
	else:
		player.motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
		 

#func _input(event: InputEvent) -> void:
	#if not enabled: return
	#if event.is_action_pressed("up"):
		#_jump()


func _physics_process(delta: float) -> void:
	if not enabled: return
	if player.is_on_ceiling() and not was_on_ceiling:
		_head_bonk()
	elif player.is_on_floor() and not was_grounded:
		_land()
	
	var input_dir: float = Input.get_axis("left", "right")
	player.velocity.x = input_dir * _move_speed
	
	if not player.is_on_floor():
		var grav: float = player.get_gravity().y
		if player.velocity.y > 0:
			grav *=5
		player.velocity.y += grav * delta
		
	
	was_grounded = player.is_on_floor()
	was_on_ceiling = player.is_on_ceiling()
	player.move_and_slide()

func _jump() -> void:
	if not enabled: return
	if player.is_on_floor():
		player.velocity.y -= _jump_height
		jump.emit()


func _land() -> void:
	if not enabled: return
	land.emit()

func _head_bonk() -> void:
	if not enabled: return
	player.velocity.y = 0
	head_bonk.emit()
