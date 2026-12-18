class_name DeathComponent
extends Node

signal before_death
signal after_death

@export_category("Dependencies")
@export var actor: Node
@export var destroy_on_death: bool

@export var health_component: HealthComponent
func _ready() -> void:
	health_component.health_depleted.connect(_on_health_depleted)

func _on_health_depleted() -> void:
	before_death.emit()
	if destroy_on_death:
		actor.queue_free()
	after_death.emit()
