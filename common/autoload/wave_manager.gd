extends Node

@onready var factory: InvaderFactory = $"../Main/Management/InvaderFactory"
const rows: int = 3
const columns: int = 4

var grid_size: int = 132
var enemies: Dictionary[Vector2i, Node2D]

var wave_parent: Node2D = null

var move_dir: int = 1
var move_speed: float = 0.5

var move_timer: Timer

var move_time_per_dir: int = 11
var current_move: int = 1

var should_redraw_bounds: bool = false
var wave_size: Vector2
var just_moved_down: bool = false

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
	SignalBus.wave_started.emit()

func _move_wave() -> void:
	if should_redraw_bounds:
		_redraw_bounds()
	
	if not just_moved_down:
		if wave_parent.position.x + wave_size.x + grid_size >= get_viewport().get_visible_rect().size.x:
			print("Dort")
			wave_parent.position.y += grid_size
			move_dir *= -1
			just_moved_down = true
			return
		elif wave_parent.position.x <= 0:
			wave_parent.position.y += grid_size
			move_dir *= -1
			just_moved_down = true
			return
	just_moved_down = false
	wave_parent.position.x += grid_size * move_dir

func create_wave(difficulty: int = 0) -> void:
	move_dir = 1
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
			enemies.get_or_add(spawn_pos, e as Enemy)
			spawn_pos.y += 1
			wave_parent.add_child(e)
		spawn_pos.x += 1
		spawn_pos.y = 0
	
	_reposition()
	should_redraw_bounds = true

func _reposition() -> void:
	wave_parent.position += Vector2(grid_size, grid_size)


func _on_enemy_died(enemy: Enemy) -> void:
	enemies[enemies.find_key(enemy)] = null
	should_redraw_bounds = true
	if enemies.size() < 1:
		SignalBus.wave_beat.emit()


func _redraw_bounds() -> void:
	should_redraw_bounds = false
	
	var collapse_left: bool = true
	var collapse_right: bool = true
	for i in rows:
		if enemies[Vector2i(get_first_column(), i)] != null: collapse_left = false
		if enemies[Vector2i(get_columns(), i)] != null: collapse_right = false
	if collapse_left:
		for i in rows:
			enemies.erase(Vector2i(0, i))
		collapse_left = false
		
	if collapse_right:
		for i in rows:
			enemies.erase(Vector2i(get_columns(), i))
		collapse_right = false
	
	
	wave_size = Vector2.ZERO
	var biggest_width: float = 0
	var biggest_height: float = 0
	for enemy in enemies.values():
		if enemy != null:
			if enemy.position.x > biggest_width:
				biggest_width = enemy.position.x
			if enemy.position.y > biggest_height:
				biggest_height = enemy.position.y
		
	wave_size = Vector2(biggest_width, biggest_height)

func get_columns() -> int:
	var greatest: int = 0
	for n in enemies.keys():
		if n.x > greatest:
			greatest = n.x
	return greatest

func get_first_column() -> int:
	var least: int = 20
	for n in enemies.keys():
		if n.x < least:
			least = n.x
	return least
