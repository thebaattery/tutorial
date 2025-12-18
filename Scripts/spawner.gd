extends Node2D

var interval : float = 5

var item : PackedScene = preload("res://Scenes/dropping_item.tscn") # So we can spawn the item

func _ready() -> void:
	$Timer.wait_time = interval
	$Timer.start()


func _on_timer_timeout() -> void:
	var item_instantiated = item.instantiate()
	position.x = randf_range(25,1127)
	item_instantiated.position = position
	get_parent().call_deferred("add_child",item_instantiated) # Spawns the item
