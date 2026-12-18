class_name Enemy
extends CharacterBody2D

@export var death_component: DeathComponent

func _ready() -> void:
	death_component.before_death.connect(_on_before_death)

func _on_before_death() -> void:
	SignalBus.enemy_died.emit(self)
