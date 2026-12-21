extends RigidBody2D
@onready var cooldown: Timer = $"../cooldown"
@onready var in_mouth_timer: Timer = $"../MonsterMouth/inMouthTimer"

@onready var bonus_hole: Area2D = $"../BonusHole"

@onready var hit_timer: Timer = $hitTimer

@onready var delay: Timer = $Delay


signal scored(points)
var inMouth := false
var inButt := false
var inMonsterMouth := false
#var health := 3
var spawn_pos : Vector2

var touch_launcher = false
var touch_stopper = false
var direction = [-200,200]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	contact_monitor = true
	max_contacts_reported = 10
	spawn_pos = global_position
	#lives.text = "x" + str(health)
	
	
		
		
	
	
	

func reset_pos():
	set_deferred("global_position", spawn_pos)
	linear_velocity = Vector2.ZERO
	angular_velocity = 0.0
	
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if demon_hit.is_hit == true:
		
	
	
		scored.emit(100)
	
	
	
	
#----------restarts player when the ball falls down the final hole-----------

#-----------------------------------------------------------------------

#-----------Teleports the ball from in the mouth and out the butt and vise versa-------
func _on_cooldown_timeout() -> void:
	if inMouth == true:
		position.x = 808
		position.y = 5
		freeze = false
		show()
		inMouth = false
		
		
	if inButt == true:
		position.x = 404
		position.y = 5
		freeze = false
		show()
		inButt = false
		print (position.x, ", ", position.y)
		
func _on_mouth_body_exited(body: RigidBody2D) -> void:
	if body is RigidBody2D:
		body.set_deferred("freeze", true)
		body.hide()
		cooldown.start()
		inMouth = true


func _on_butt_body_entered(body: Node2D) -> void:
	if body is RigidBody2D:
		body.set_deferred("freeze", true)
		body.hide()
		cooldown.start()
		inButt = true
#-------------------------------------------------------------------------

#-------------Points for hitting stuff------------------
func _on_body_entered(body: Node) -> void:
	if body.is_in_group("bumpers"):
		scored.emit(100)
	if body.is_in_group("bumpers01"):
		scored.emit(500)
	if body.is_in_group("bumpers02"):
		scored.emit(200)
	
	
#----------------------------------------------------------

func get_random_direction():
	position.y += [-100, 100].pick_random()
	position.x += [-100, 100].pick_random()
	

func _on_monster_mouth_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		body.hide()
		body.set_deferred("freeze", true)
		in_mouth_timer.start()
		
		


func _on_in_mouth_timer_timeout() -> void:
	show()
	freeze = false
	get_random_direction()
	


func _on_little_slot_machine_random_pos() -> void:
	var rand_int = randi_range(1,5)
	
	
	if rand_int == 1:
		#print ("position 01")
		show()
		#freeze = false
		position.x = 559
		position.y = -1077
		
		
	elif rand_int == 2:
		#print ("position 02")
		show()
		#freeze = false
		position.x = 885
		position.y = -366
		
		
	elif rand_int == 3:
		#print ("position 03")
		show()
		#freeze = false
		position.x = 625
		position.y = 325
		
		
	elif rand_int == 4:
		#print ("position 04")
		show()
		#freeze = false
		position.x = 883
		position.y = -893
		
		
	elif rand_int == 5:
		#print ("position 05")
		show()
		#freeze = false
		position.x = 822
		position.y = 156
		


func _on_green_mouth_body_entered(body: RigidBody2D) -> void:
	if body.name == "Ball":
		body.set_deferred("freeze", true)
		$Reset_pos.start()

func _on_bonus_hole_body_exited(body: RigidBody2D) -> void:
	body.linear_velocity = Vector2(-450,1000)


func _on_rotating_hole_body_exited(body: Node2D) -> void:
	if body.name == "Ball":
		body.set_deferred("freeze", true)
		delay.start()
		


func _on_delay_timeout() -> void:
	
	freeze = false
	linear_velocity = Vector2(direction.pick_random(),1000)


func _on_slot_machine_body_exited(body: Node2D) -> void:
	show()
	linear_velocity = Vector2(1550,400)


func _on_reset_pos_timeout() -> void:
	freeze = false
	reset_pos()


func _on_reset_ball_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		body.set_deferred("freeze", true)
		#set_deferred("global_position", spawn_pos)
		linear_velocity = Vector2.ZERO
		angular_velocity = 0.0
		$Reset_pos.start()


func _on_slow_down_ball_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		print ("gay")
		body.linear_velocity = Vector2(-100,-400)
