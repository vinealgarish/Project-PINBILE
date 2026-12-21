extends Area2D

@onready var timer: Timer = $Timer

var random_outcome = randi_range(1,8)
signal random_pos

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		var random_outcome = randi_range(1,8)
		$"../Ball".set_deferred("freeze", true)
		$"../Ball".hide()
		timer.start()


func _on_timer_timeout() -> void:
	var random_outcome = randi_range(1,8)
	
	
	
	
	if random_outcome == 1:
		print ("you get 100,000 points")
		$"../Ball".scored.emit(100000)
		$"../Ball".set_deferred("freeze", false)
		$"../Ball".show()
		
	elif random_outcome == 2:
		print ("2x multipler")
		int($"..".score * 1.5)
		$"../Ball".set_deferred("freeze", false)
		$"../Ball".show()
		
	elif random_outcome == 3:
		print ("extra life")
		UI_objects.health += 1
		UI_objects.past_lives += 1
		$"../Reset_ball".lives.text = "x" + str(UI_objects.health)
		$"../Ball".set_deferred("freeze", false)
		$"../Ball".show()
		
	elif random_outcome == 4:
		print ("10,000 points")
		$"../Ball".scored.emit(10000)
		$"../Ball".set_deferred("freeze", false)
		$"../Ball".show()
		
	elif random_outcome == 5:
		print ("lose a life!")
		UI_objects.health -= 1
		UI_objects.past_lives -= 1
		$"../Reset_ball".lives.text = "x" + str(UI_objects.health)
		$"../Ball".set_deferred("freeze", false)
		$"../Ball".show()
		
	elif random_outcome == 6:
		print ("500 points")
		$"../Ball".scored.emit(500)
		$"../Ball".set_deferred("freeze", false)
		$"../Ball".show()
		
	elif random_outcome == 7:
		print ("position randomized")
		random_pos.emit()
		$"../Ball".set_deferred("freeze", false)
		$"../Ball".show()
		
	elif random_outcome == 8:
		print ("position randomized")
		random_pos.emit()
		$"../Ball".set_deferred("freeze", false)
		$"../Ball".show()
	
	
	
	
