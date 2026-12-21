extends Node


@onready var ball: RigidBody2D = $Ball
@onready var timer: Timer = $Timer

var boss_health := 3

var direction := [-1500,1500]
var start_direction := [-200,200]

#var player_health := 0


#var direction = (target_position - global_position) 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ball.hide()
	ball.freeze = true
	timer.start()
	#ball.show()
	
	ball.linear_velocity = Vector2(start_direction.pick_random(),100)
	#player_health = UI_objects.health
	
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if boss_health <= 0:
		
		UI_objects.past_lives += 1 #You win an extra life
		
		UI_objects.score += 200000 #200,000 points
		
		demon_nums.spawn_boss_demon = false
		demon_nums.boss_died = false
		demon_nums.number_of_demons = 50
		
		
	
		get_tree().change_scene_to_file("res://Scenes/main.tscn")
		
		print ("boss spawn is " + str(demon_nums.spawn_boss_demon))


func _on_goal_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		body.hide()
		body.set_deferred("freeze", true) 
		timer.start()
		boss_health -= 1
		
		
		


func _on_timer_timeout() -> void:
	
	#print (boss_health)
	ball.freeze = false
	ball.show()
	


func _on_goal_body_exited(body: Node2D) -> void:
	body.show()
	ball.linear_velocity = Vector2(direction.pick_random(),1000)
	body.position.x = 550 
	print (ball.linear_velocity.x)
