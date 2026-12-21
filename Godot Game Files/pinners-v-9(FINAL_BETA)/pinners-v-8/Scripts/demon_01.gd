extends Area2D




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func hit():
	demon_nums.number_of_demons -= 1
	
	#print (demon_nums.number_of_demons)

func die():
	demon_hit.died.emit(self)
	queue_free()
	
	
func _on_body_entered(body: RigidBody2D) -> void:
	if body.name == "Ball":
		hit()
		demon_hit.is_hit = true
		#print ("demon hit:" + str(demon_hit.is_hit))
		die()
		
