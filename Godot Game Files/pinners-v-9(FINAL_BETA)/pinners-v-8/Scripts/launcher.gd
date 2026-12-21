extends RigidBody2D



@export var pull_force := 30000.0

@export var spring_strength := 80.0
@export var damping := 4.0 

@export var charge_time := 0.9
@onready var launch_ball_timer: Timer = $launch_ball_timer

var rest_position : Vector2

var charging := false

var ball_still_in_launcher := true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rest_position = global_position
	

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	state.linear_velocity.x = 0.0
	
	state.transform.origin.x = rest_position.x
	state.angular_velocity = 0.0
	state.transform = state.transform.rotated(-state.transform.get_rotation())
	
	var force := 0.0
	if charging:
		force += pull_force
	
	var displacement = rest_position.y - state.transform.origin.y
	force += displacement * spring_strength
	
	force -= state.linear_velocity.y * damping
	
	apply_central_force(Vector2(0,force))
	
	
	
	
	#apply_central_force(Vector2(0,force))
		
		


func _on_detect_ball_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		launch_ball()
		ball_still_in_launcher = true
		print ("its " + str(ball_still_in_launcher) + " that ball is in launcher")
		$timerForGreenMouth.start()
		
		
		
		

func launch_ball():
	if charging:
		return 
	
	charging = true
	
	await get_tree().create_timer(charge_time).timeout
	
	charging = false




func _on_timer_for_green_mouth_timeout() -> void:
	ball_still_in_launcher = false
	print ("ball is no longer in launcher")
	#print (ball_still_in_launcher)



	
