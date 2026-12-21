extends Area2D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		#demon_nums.times_fight_reset += 1
		#UI_objects.health = UI_objects.past_lives
		get_tree().change_scene_to_file("res://Scenes/main.tscn")
