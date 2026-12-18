class_name PlayerDefault
extends State

@export_category("Parameters")
@export_category("References")
@export_category("Dependencies")
@export var player: Player
@export var movement_controller: MovementController
@export var health_component: HealthComponent

func Enter() -> void:
	movement_controller.enabled = true
	health_component.health_depleted.connect(_died)

func _died() -> void:
	Transitioned.emit(self, "Dead")

func Exit() -> void:
	health_component.health_depleted.disconnect(_died)


func Update(_delta : float) -> void:
	pass

func Physics_Update(_delta : float) -> void:
	pass
