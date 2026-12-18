class_name PlayerDefault
extends State

@export_category("Parameters")
@export_category("References")
@export_category("Dependencies")
@export var player: Player
@export var movement_controller: MovementController
@export var health_component: HealthComponent
@export var shoot_pos: Marker2D

var in_state: bool = false

func _input(event: InputEvent) -> void:
	if not in_state: return
	if event.is_action_pressed("action_1"):
		_shoot()

func Enter() -> void:
	in_state = true
	movement_controller.enabled = true
	health_component.health_depleted.connect(_died)

func _died() -> void:
	Transitioned.emit(self, "Dead")

func Exit() -> void:
	health_component.health_depleted.disconnect(_died)
	in_state = false


func Update(_delta : float) -> void:
	pass

func Physics_Update(_delta : float) -> void:
	pass


func _shoot() -> void:
	GameManager.create_bullet(shoot_pos.global_position)
