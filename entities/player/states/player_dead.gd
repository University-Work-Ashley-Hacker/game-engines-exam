class_name PlayerDead
extends State

@export_category("Dependencies")
@export var player: Player

func Enter() -> void:
	player.queue_free()

func Exit() -> void:
	pass

func Update(_delta : float) -> void:
	pass

func Physics_Update(_delta : float) -> void:
	pass
