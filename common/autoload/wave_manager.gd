extends Node

@onready var factory: InvaderFactory = $"../Main/Management/InvaderFactory"
const rows: int = 3
const columns: int = 4

signal wave_beat

var grid_size: int = 132
var enemies: Array[Node2D]

var wave_parent: Node2D = null

var move_dir: int = 1
var prev_move_dir: int = 1
var move_speed: float = 0.5

var move_timer: Timer

var move_time_per_dir: int = 11
var current_move: int = 1

var difficulty_speed_dict: Dictionary[int, float] = {
	0: 1.0,
	1: 0.5,
	2: 0.35,
	3: 0.2,
	4: 0.15,
	5: 0.1,
	6: 0.01, #Good luck
}

func _ready() -> void:
	move_timer = Timer.new()
	move_timer.autostart = false
	move_timer.one_shot = false
	add_child(move_timer)
	
	SignalBus.enemy_died.connect(_on_enemy_died)
	

func start() -> void:
	move_timer.start(move_speed)
	move_timer.timeout.connect(_move_wave)

func _move_wave() -> void:
	wave_parent.position.x += grid_size * move_dir
	current_move += 1
	if move_dir == 0:
		wave_parent.position.y += grid_size
		move_dir = prev_move_dir * -1
	if move_time_per_dir == current_move:
		current_move = 0
		move_dir = 0
		return
	
	prev_move_dir = move_dir
		

func create_wave(difficulty: int = 0) -> void:
	move_dir = 1
	prev_move_dir = -1
	current_move = 1
	move_speed = difficulty_speed_dict[difficulty]
	wave_parent = Node2D.new()
	wave_parent.name = "WaveParent"
	GameManager.add_entity(wave_parent)
	var spawn_pos: Vector2i = Vector2.ZERO
	for c in columns:
		for r in rows:
			var e: Node2D = factory.create_enemy()
			e.position = spawn_pos * grid_size
			spawn_pos.y += 1
			wave_parent.add_child(e)
			enemies.append(e as Enemy)
		spawn_pos.x += 1
		spawn_pos.y = 0
	
	_reposition()

func _reposition() -> void:
	wave_parent.position += Vector2(grid_size, grid_size)


func _on_enemy_died(enemy: Enemy) -> void:
	enemies.erase(enemy)
	if enemies.size() < 1:
		wave_beat.emit()
