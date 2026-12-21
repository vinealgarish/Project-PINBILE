extends Node

var save_path = "user://Scoreboard.save"
#const save_path = "highscore_screen.json"

var scoreboard: Array[int] = [10, 5, 0, 0, 0, 0, 0,0,0,0]
var playerscore := 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	load_scores()
	
	$"10thPlace".text = "10. " + str(scoreboard[9])
	$"9thPlace".text = "9. " + str(scoreboard[8])
	$"8thPlace".text = "8. " + str(scoreboard[7])
	$"7thPlace".text = "7. " + str(scoreboard[6])
	$"6thPlace".text = "6. " + str(scoreboard[5])
	$"5thPlace".text = "5. " + str(scoreboard[4])
	$"4thPlace".text = "4. " + str(scoreboard[3])
	$"3thPlace".text = "3. " + str(scoreboard[2])
	$"2thPlace".text = "2. " + str(scoreboard[1])
	$"1thPlace".text = "1. " + str(scoreboard[0])
	
	playerscore = UI_objects.score
	
	
	if playerscore > scoreboard[0]:
		scoreboard[9] = scoreboard[8]
		scoreboard[8] = scoreboard[7]
		scoreboard[7] = scoreboard[6]
		scoreboard[6] = scoreboard[5]
		scoreboard[5] = scoreboard[4]
		scoreboard[4] = scoreboard[3]
		scoreboard[3] = scoreboard[2]
		scoreboard[2] = scoreboard[1]
		scoreboard[1] = scoreboard[0]
		scoreboard[0] = playerscore
		
		$"1thPlace".text = "1. " + str(scoreboard[0])
		$"2thPlace".text = "2. " + str(scoreboard[1])
		$"3thPlace".text = "3. " + str(scoreboard[2])
		$"4thPlace".text = "4. " + str(scoreboard[3])
		$"5thPlace".text = "5. " + str(scoreboard[4])
		$"6thPlace".text = "6. " + str(scoreboard[5])
		$"7thPlace".text = "7. " + str(scoreboard[6])
		$"8thPlace".text = "8. " + str(scoreboard[7])
		$"9thPlace".text = "9. " + str(scoreboard[8])
		$"10thPlace".text = "10. " + str(scoreboard[9])
	else:
		pass	
		
	if playerscore > scoreboard[1] and playerscore < scoreboard[0]:
		
		scoreboard[9] = scoreboard[8]
		scoreboard[8] = scoreboard[7]
		scoreboard[7] = scoreboard[6]
		scoreboard[6] = scoreboard[5]
		scoreboard[5] = scoreboard[4]
		scoreboard[4] = scoreboard[3]
		scoreboard[3] = scoreboard[2]
		scoreboard[2] = scoreboard[1]
		scoreboard[1] = playerscore
		
		$"2thPlace".text = "2. " + str(scoreboard[1])
		$"3thPlace".text = "3. " + str(scoreboard[2])
		$"4thPlace".text = "4. " + str(scoreboard[3])
		$"5thPlace".text = "5. " + str(scoreboard[4])
		$"6thPlace".text = "6. " + str(scoreboard[5])
		$"7thPlace".text = "7. " + str(scoreboard[6])
		$"8thPlace".text = "8. " + str(scoreboard[7])
		$"9thPlace".text = "9. " + str(scoreboard[8])
		$"10thPlace".text = "10. " + str(scoreboard[9])
	else:
		pass	
	
	if playerscore > scoreboard[2] and playerscore < scoreboard[1]:
		
		scoreboard[9] = scoreboard[8]
		scoreboard[8] = scoreboard[7]
		scoreboard[7] = scoreboard[6]
		scoreboard[6] = scoreboard[5]
		scoreboard[5] = scoreboard[4]
		scoreboard[4] = scoreboard[3]
		scoreboard[3] = scoreboard[2]
		scoreboard[2] = playerscore
		
		$"3thPlace".text = "3. " + str(scoreboard[2])
		$"4thPlace".text = "4. " + str(scoreboard[3])
		$"5thPlace".text = "5. " + str(scoreboard[4])
		$"6thPlace".text = "6. " + str(scoreboard[5])
		$"7thPlace".text = "7. " + str(scoreboard[6])
		$"8thPlace".text = "8. " + str(scoreboard[7])
		$"9thPlace".text = "9. " + str(scoreboard[8])
		$"10thPlace".text = "10. " + str(scoreboard[9])
	else:
		pass	
	if playerscore > scoreboard[3] and playerscore < scoreboard[2]:
		
		scoreboard[9] = scoreboard[8]
		scoreboard[8] = scoreboard[7]
		scoreboard[7] = scoreboard[6]
		scoreboard[6] = scoreboard[5]
		scoreboard[5] = scoreboard[4]
		scoreboard[4] = scoreboard[3]
		scoreboard[3] = playerscore
		
		$"4thPlace".text = "4. " + str(scoreboard[3])
		$"5thPlace".text = "5. " + str(scoreboard[4])
		$"6thPlace".text = "6. " + str(scoreboard[5])
		$"7thPlace".text = "7. " + str(scoreboard[6])
		$"8thPlace".text = "8. " + str(scoreboard[7])
		$"9thPlace".text = "9. " + str(scoreboard[8])
		$"10thPlace".text = "10. " + str(scoreboard[9])
	
	else:
		pass	
	if playerscore > scoreboard[4] and playerscore < scoreboard[3]:
		
		scoreboard[9] = scoreboard[8]
		scoreboard[8] = scoreboard[7]
		scoreboard[7] = scoreboard[6]
		scoreboard[6] = scoreboard[5]
		scoreboard[5] = scoreboard[4]
		scoreboard[4] = playerscore
		
		$"5thPlace".text = "5. " + str(scoreboard[4])
		$"6thPlace".text = "6. " + str(scoreboard[5])
		$"7thPlace".text = "7. " + str(scoreboard[6])
		$"8thPlace".text = "8. " + str(scoreboard[7])
		$"9thPlace".text = "9. " + str(scoreboard[8])
		$"10thPlace".text = "10. " + str(scoreboard[9])
	
	else:
		pass	
	
	if playerscore > scoreboard[5] and playerscore < scoreboard[4]:
		
		scoreboard[9] = scoreboard[8]
		scoreboard[8] = scoreboard[7]
		scoreboard[7] = scoreboard[6]
		scoreboard[6] = scoreboard[5]
		scoreboard[5] = playerscore
		
		$"6thPlace".text = "6. " + str(scoreboard[5])
		$"7thPlace".text = "7. " + str(scoreboard[6])
		$"8thPlace".text = "8. " + str(scoreboard[7])
		$"9thPlace".text = "9. " + str(scoreboard[8])
		$"10thPlace".text = "10. " + str(scoreboard[9])
	
	else:
		pass	
		
	if playerscore > scoreboard[6] and playerscore < scoreboard[5]:
		scoreboard[9] = scoreboard[8]
		scoreboard[8] = scoreboard[7]
		scoreboard[7] = scoreboard[6]
		scoreboard[6] = playerscore
		
		$"7thPlace".text = "7. " + str(scoreboard[6])
		$"8thPlace".text = "8. " + str(scoreboard[7])
		$"9thPlace".text = "9. " + str(scoreboard[8])
		$"10thPlace".text = "10. " + str(scoreboard[9])
	
	else:
		pass	
		
	if playerscore > scoreboard[7] and playerscore < scoreboard[6]:
		
		scoreboard[9] = scoreboard[8]
		scoreboard[8] = scoreboard[7]
		scoreboard[7] = playerscore
		
		$"8thPlace".text = "8. " + str(scoreboard[7])
		$"9thPlace".text = "9. " + str(scoreboard[8])
		$"10thPlace".text = "10. " + str(scoreboard[9])
	
	else:
		pass
		
	if playerscore > scoreboard[8] and playerscore < scoreboard[7]:
		scoreboard[9] = scoreboard[8]
		scoreboard[8] = playerscore
		
		$"9thPlace".text = "9. " + str(scoreboard[8])
		$"10thPlace".text = "10. " + str(scoreboard[9])
		
	else:
		pass
		
	if playerscore > scoreboard[9] and playerscore < scoreboard[8]:
		
		scoreboard[9] = playerscore
		$"10thPlace".text = "10. " + str(scoreboard[9])
	
	else:
		pass
		
	for i in range(len(scoreboard)):
		print (scoreboard[i])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	save_scores()
	get_tree().change_scene_to_file("res://Scenes/start_menu.tscn")
	UI_objects.score = 0
	UI_objects.health = 3
	UI_objects.past_lives = 3

func save_scores():
	var file = FileAccess.open(save_path,FileAccess.WRITE)
	file.store_var(scoreboard[9])
	file.store_var(scoreboard[8])
	file.store_var(scoreboard[7])
	file.store_var(scoreboard[6])
	file.store_var(scoreboard[5])
	file.store_var(scoreboard[4])
	file.store_var(scoreboard[3])
	file.store_var(scoreboard[2])
	file.store_var(scoreboard[1])
	file.store_var(scoreboard[0])

func load_scores():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path,FileAccess.READ)
		scoreboard[9] = file.get_var(scoreboard[9])
		scoreboard[8] = file.get_var(scoreboard[8])
		scoreboard[7] = file.get_var(scoreboard[7])
		scoreboard[6] = file.get_var(scoreboard[6])
		scoreboard[5] = file.get_var(scoreboard[5])
		scoreboard[4] = file.get_var(scoreboard[4])
		scoreboard[3] = file.get_var(scoreboard[3])
		scoreboard[2] = file.get_var(scoreboard[2])
		scoreboard[1] = file.get_var(scoreboard[1])
		scoreboard[0] = file.get_var(scoreboard[0])
	else:
		print ("no data found...")
		scoreboard[9] = 0
		scoreboard[8] = 0
		scoreboard[7] = 0
		scoreboard[6] = 0
		scoreboard[5] = 0
		scoreboard[4] = 0
		scoreboard[3] = 0
		scoreboard[2] = 0
		scoreboard[1] = 5
		scoreboard[0] = 10
	
