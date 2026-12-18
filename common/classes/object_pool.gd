class_name ObjectPool2D
extends Node

@export_category("Dependencies")
@export var object: PackedScene
@export var initial_size: int = 10
var objects: Array[Node2D]

@export var debug: bool = false


func _ready() -> void:
	for i in initial_size:
		var obj := _create_object()
		objects.append(obj)

func _print(text: String) -> void:
	if debug: print_rich("[b][color=blue]ObjectPool: [/color][/b]" + text)

func retrieve_from_pool() -> Node2D:
	if objects.size() <= 0:
		var new_obj := _create_object()
		new_obj.get_node("%PooledObject2D").before_retrieved_from_pool.emit()

		new_obj.set_process(true)
		_print("Created new")
		new_obj.get_node("%PooledObject2D").retrieved_from_pool.emit()
		return new_obj
	
	var obj = objects.pop_back()
	obj.get_node("%PooledObject2D").before_retrieved_from_pool.emit()
	obj.set_process(true)
	_print("Retrieved from pool")
	obj.get_node("%PooledObject2D").retrieved_from_pool.emit()
	return obj

func return_to_pool(obj: Node2D) -> void:
	obj.set_process(false)
	obj.reparent(self)
	self.remove_child(obj)
	objects.append(obj)
	obj.get_node("%PooledObject2D").returned_to_pool.emit()

func _create_object() -> Node2D:
	var instance: Node2D = object.instantiate() as Node2D
	add_child(instance) # runs _ready(), so connections exist before first use
	remove_child(instance)
	(instance.get_node("%PooledObject2D") as PooledObject2D).pool = self
	return instance
