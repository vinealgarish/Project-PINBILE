extends Area2D

@onready var timer: Timer = $Timer

var random_outcome = randi_range(1,4)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		random_outcome = randi_range(1,4)
		$"../Ball".hide()
		$"../Ball".set_deferred("freeze", true)
		timer.start()
		

func _on_timer_timeout() -> void:
	if random_outcome == 1:
		$"../Ball".scored.emit(50000)
		print ("you win 50,000 points")
		$"../Ball".show()
		$"../Ball".set_deferred("freeze", false)
	
	elif random_outcome == 2:
		$"../Ball".scored.emit(300000)
		print ("you win 300,000 points")
		#$"../Ball".show()
		$"../Ball".set_deferred("freeze", false)
	
	elif random_outcome == 3:
		$"../Ball".scored.emit(500000)
		print ("you win 500,000 points")
		#$"../Ball".show()
		$"../Ball".set_deferred("freeze", false)
		
	elif random_outcome == 4:
		demon_nums.number_of_demons = 50
		demon_nums.spawn_boss_demon = false
		print (demon_nums.spawn_boss_demon) 
		print ("the number of demons has reset to: " + str(demon_nums.number_of_demons))
		#$"../Ball".show()
		$"../Ball".set_deferred("freeze", false)
