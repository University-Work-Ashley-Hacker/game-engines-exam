class_name EnemyDefault
extends State

@export var actor: CharacterBody2D
@export var move_timer: Timer
@export var stat_component: StatComponent
@export var health_component: HealthComponent
@export var sprite_2d: Sprite2D

var _move_dir: int = 1:
	get:
		return _move_dir
	set(value):
		_move_dir = value
		if value == 1:
			sprite_2d.flip_h = false
		elif value == -1:
			sprite_2d.flip_h = true
var _move_speed: float = 20

func _ready() -> void:
	_move_speed = stat_component.stats.move_speed

func Enter() -> void:
	move_timer.timeout.connect(change_dir)

func Exit() -> void:
	move_timer.timeout.disconnect(change_dir)

func Update(_delta : float) -> void:
	pass

func Physics_Update(_delta : float) -> void:
	actor.velocity.x = _move_dir * _move_speed
	actor.move_and_slide()

func change_dir() -> void:
	_move_dir *= -1
