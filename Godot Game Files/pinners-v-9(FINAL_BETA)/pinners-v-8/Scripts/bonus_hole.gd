extends Area2D

@onready var cooldown: Timer = $"../cooldown"

var word = ['S', 'I', 'N']
var new_word = []

signal ball_in_hole
#var complete := true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		$"../Ball".set_deferred("freeze", true)
		$"../Ball".hide()
		cooldown.start()
		new_word.append(word[0])
		word.remove_at(0)
		print (new_word)
	if len(word) == 0:
		
		print ("you win")
		$"../Ball".scored.emit(5000000)
		while len(new_word) != 0:
			word.append(new_word[0])
			new_word.remove_at(0)
	
	
			
		


func _on_cooldown_timeout() -> void:
	$"../Ball".set_deferred("freeze", false)
	$"../Ball".show()
