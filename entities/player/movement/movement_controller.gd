class_name MovementController
extends Node

@export var enabled: bool = true:
	get:
		return enabled
	set(value):
		enabled = value
		_on_enable_state_changed(value)

func _on_enable_state_changed(_state: bool) -> void:
	pass
