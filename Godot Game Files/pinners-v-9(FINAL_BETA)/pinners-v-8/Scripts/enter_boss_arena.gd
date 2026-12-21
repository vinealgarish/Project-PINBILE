extends Area2D

var new_position : Vector2 

var start_position : Vector2

var moved := false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_position = Vector2(575, -1422)
	start_position = position
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if demon_nums.spawn_boss_demon == true and !moved and demon_nums.number_of_demons < 1:
		position.y = -1150 
		moved = true
		print ("spawn_demon equals true")
	elif demon_nums.spawn_boss_demon == false:
		position = start_position
		#print ("spawn_demon equals false")
		moved = false

	#print ("moved: " + str(moved) + ", spawn_boss_demon: " + str(demon_nums.spawn_boss_demon) )
	
	
		
		
	
		
func reset_enter_boss_area():
	position = start_position
	moved = false
		
			


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		#print ("enter the boss arena scene")
		reset_enter_boss_area()
		demon_nums.spawn_boss_demon = false
		#print (demon_nums.spawn_boss_demon)
		get_tree().change_scene_to_file("res://Scenes/boss_zone.tscn")
