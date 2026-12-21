extends Area2D

#@onready var ball: RigidBody2D = $Ball
@onready var timer: Timer = $Timer


var word = ["H", "E", "L", "L"]
var new_word = []



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
	


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		$"..".speed = 0 #this stops the speed of the roller
		#$"../../Ball".position.x = 550
		timer.start()
		$"../../Ball".set_deferred("freeze", true)
		$"../../Ball".hide()
		
		new_word.append(word[0])
		word.remove_at(0)
		print (new_word)
		if len(word) == 0:
			
			print ("you win")
			$"../../Ball".scored.emit(7600000)
			while len(new_word) != 0:
				word.append(new_word[0])
				new_word.remove_at(0)



	


func _on_timer_timeout() -> void:
	$"../../Ball".position.x = 573
	$"../../Ball".position.y = -1104
	#$"../../Ball".set_deferred("freeze", false)
	$"../../Ball".show()
	$"..".speed = -4 #this makes the roller move again



	
