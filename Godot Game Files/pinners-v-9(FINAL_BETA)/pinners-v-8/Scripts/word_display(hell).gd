extends Area2D

var counter := 0
@onready var h: Sprite2D = $H
@onready var e: Sprite2D = $E
@onready var l: Sprite2D = $L
@onready var l_01: Sprite2D = $L_01

@onready var cooldown: Timer = $"../../cooldown"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	h.hide()
	e.hide()
	l.hide()
	l_01.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	



func _on_rotating_hole_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		counter += 1
		if counter == 1:
			h.show()
			cooldown.start()
		if counter == 2:
			e.show()
			cooldown.start()
		if counter == 3:
			l.show()
			cooldown.start()
		if counter == 4:
			l_01.show()
			cooldown.start()
		if counter >= 4:
			counter = 0

func _on_cooldown_timeout() -> void:
	h.hide()
	e.hide()
	l.hide()
	l_01.hide()
	
