extends CharacterBody2D

var speed : float = 25000

func _physics_process(delta: float) -> void:
	var input_dir : float = Input.get_action_strength("Right") - Input.get_action_strength("Left") # Gets the direction of movement
	# Right = +1 Left = -1
	
	velocity.x = input_dir * speed * delta # Calculates the velocity
	# Delta is the time between frames
	# e.g. 30fps means delta = 33ms
	# This is so movement is consistent regardless of framerate
	
	move_and_slide() # Applies velocity to the position
