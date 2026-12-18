class_name ScoreUi
extends Label

@export_category("External Dependencies")
var current_score: int = 0

func _ready() -> void:
	SignalBus.enemy_died.connect(_on_enemy_died)

func _on_enemy_died(_enemy: Enemy) -> void:
	current_score += 100
	text = "Score: " + str(current_score)
