extends RigidBody2D

@onready var hide_timer: Timer = $hideTimer
@onready var show_timer: Timer = $showTimer



var tongue_up = true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide_timer.start()
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if tongue_up == false:
		hide()
		position.x = 0
		position.y = 0
		
		hide_timer.start()
	if tongue_up == true:
		show()
		show_timer.start()
		position.x = 443
		position.y = -402
		
	



func _on_hide_timer_timeout() -> void:
	tongue_up = false
	


func _on_show_timer_timeout() -> void:
	tongue_up = true
	
