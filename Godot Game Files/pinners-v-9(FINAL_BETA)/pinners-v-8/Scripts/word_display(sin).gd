extends Area2D

var counter := 0
@onready var not_filled: Sprite2D = $NotFilled
@onready var s: Sprite2D = $S
@onready var i: Sprite2D = $I
@onready var n: Sprite2D = $N


@onready var cooldown: Timer = $"../../cooldown"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	counter = 0
	s.hide()
	i.hide()
	n.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_bonus_hole_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
	
		counter += 1
		print (counter)
		
		if counter == 1:
			s.show()
			cooldown.start()
		if counter == 2:
			i.show()
			cooldown.start()
		if counter == 3:
			n.show()
			cooldown.start()
		if counter >= 3:
			counter = 0
	


func _on_cooldown_timeout() -> void:
	s.hide()
	i.hide()
	n.hide()
