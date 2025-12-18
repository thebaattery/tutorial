extends Node2D

var points : int = 0

func _process(delta: float) -> void:
	$Label.text = "Points: " + str(points)
