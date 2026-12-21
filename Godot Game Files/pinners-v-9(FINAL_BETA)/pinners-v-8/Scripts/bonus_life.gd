extends Area2D

@onready var ball: RigidBody2D = $"../Ball"
@onready var lives: Label = $"../UI/Lives"
@onready var reset_ball: Area2D = $"../Reset_ball"

@onready var cooldown_01: Timer = $cooldown01

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		UI_objects.health += 1
		
		UI_objects.past_lives += 1 #we have to make sure both the
									# lives counter and past_lives counter
									# are the same so that when we do
									# actually move into the boss scene,
									# we cans store whatever the lives used
									# to be
		
		
		$"../Reset_ball".lives.text = "x" + str(UI_objects.health)
		body.hide()
		body.set_deferred("freeze", true)
		cooldown_01.start()


		


func _on_cooldown_01_timeout() -> void:
	ball.show()
	ball.freeze = false
	ball.position.y += 55
