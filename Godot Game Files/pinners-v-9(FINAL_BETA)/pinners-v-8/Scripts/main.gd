extends Node
@onready var ball: RigidBody2D = $Ball

@onready var bumpers: Node = $Bumpers
@onready var score_board: Label = $UI/Score
@onready var lives: Label = $"../UI/Lives"




var ball_scene = preload("res://Scenes/ball.tscn")



#var health := 3
var score := 0




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	#UI_objects.health = UI_objects.past_lives
	
	UI_objects.score = UI_objects.score
	ball.scored.connect(_on_ball_scored)
	score_board.text = "SCORE " + str(UI_objects.score)
	
	demon_nums.number_of_demons = 50
	
	#print ("CURRENT HEALTH = " +str(UI_objects.health))
	#print ("PAST LIVES = " +str(UI_objects.past_lives))
	
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	check_boss_spawn()
	
	
	
		
func check_boss_spawn():
	if demon_nums.number_of_demons < 1 and demon_nums.boss_died == false:
		demon_nums.spawn_boss_demon = true
	
		
		
		
	
func _on_ball_scored(points):
	UI_objects.score += points
	score_board.text = "SCORE " + str(UI_objects.score)
