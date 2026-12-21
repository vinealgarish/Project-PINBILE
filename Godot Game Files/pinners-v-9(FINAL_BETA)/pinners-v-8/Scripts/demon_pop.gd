extends Label

var new_text := str(demon_nums.number_of_demons)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print (demon_hit.is_hit)
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if demon_nums.number_of_demons > 49:
		text = "x" + str(50)
	
	if demon_hit.is_hit == true:
		#demon_nums.number_of_demons -= 1
		text = "x" + str(demon_nums.number_of_demons)
		demon_hit.is_hit = false
	if demon_nums.number_of_demons < 0:
		text = "x" + str(0)
		
		
