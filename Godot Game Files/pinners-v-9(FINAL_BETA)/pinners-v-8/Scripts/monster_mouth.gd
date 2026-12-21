extends Area2D
@onready var mouth_stay_open: Timer = $MouthOpen
@onready var mouth_stay_close: Timer = $MouthClose



@onready var ball: RigidBody2D = $"../Ball"

var open := false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mouth_stay_open.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if open == false:
		position.x = 0
		position.y = 0
		mouth_stay_close.start()
		
	if open == true:
		position.x = 607
		position.y = -283
		mouth_stay_open.start()
		


func _on_mouth_close_timeout() -> void:
	open = false
	


func _on_mouth_open_timeout() -> void:
	open = true
	
