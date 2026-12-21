extends RigidBody2D

var body_rotation := 15

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	if Input.is_action_pressed("left_paddle_button"):
		if body_rotation > -45:
			body_rotation -= 2000 * delta
		elif body_rotation <= -45:
			body_rotation = -45
	else:
		if body_rotation < 15:
			body_rotation += 3000 * delta
		if body_rotation >= 15:
			body_rotation = 15
	rotation_degrees = body_rotation
		
	
	
