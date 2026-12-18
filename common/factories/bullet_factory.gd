class_name InvaderFactory
extends Node2D

@export var bullet_pool: ObjectPool2D
@export var enemy_scene: PackedScene


func create_bullet() -> Node2D:
	return bullet_pool.retrieve_from_pool()

func create_enemy() -> Node2D:
	return enemy_scene.instantiate()
