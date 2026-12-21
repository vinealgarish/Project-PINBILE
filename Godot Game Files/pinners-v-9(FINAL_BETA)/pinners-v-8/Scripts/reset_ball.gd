extends Area2D

@onready var lives: Label = $"../UI/Lives"

@onready var enter_boss_arena: Area2D = $"../EnterBossArena"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#UI_objects.health = health
	
	UI_objects.health = UI_objects.past_lives
	
	lives.text = "x" + str(UI_objects.health)
	
	print ("current # of lives is" + str(UI_objects.past_lives))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	
	if body.name == "Ball":
		
	
		
		UI_objects.health -= 1
		UI_objects.past_lives -= 1
		
		
		
		lives.text = "x" + str(UI_objects.health)
		if lives.text == "x-1":
			lives.text = "x0"
			
		if UI_objects.health < 0:
			
			demon_nums.number_of_demons = 50
			
			UI_objects.past_lives = 3
			
			#-----when player dies, go to highscore screen-----
			
			get_tree().change_scene_to_file("res://Scenes/highscore_screen.tscn")
			
			
		
	#----after the player dies, we move onto the highscore screen-----
			#get_tree().reload_current_scene()
			#UI_objects.score = 0
		
		
		
	
	
	
