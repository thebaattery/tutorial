extends Area2D

var speed : float = 200

func _process(delta: float) -> void:
	position.y += speed * delta


func _on_area_entered(area: Area2D) -> void:
	# When it collides with the basket
	get_parent().points += 1
	queue_free()
