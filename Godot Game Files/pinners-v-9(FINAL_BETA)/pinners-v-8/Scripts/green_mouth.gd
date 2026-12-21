extends Area2D

var inside_position : Vector2
var outside_position : Vector2


@onready var launcher: RigidBody2D = $"../Launcher"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print ("ball in launcher? " + str(launcher.ball_still_in_launcher))
	
	
	inside_position = Vector2(1045, -914)
	
	outside_position = Vector2(1252, -926)
	
	if launcher.ball_still_in_launcher == true:
	
		position = outside_position
	
	else:
		print ("exits")
		position = inside_position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if launcher.ball_still_in_launcher == true:
	
		position = outside_position
	
	else:
		#print ("exits")
		position = inside_position
