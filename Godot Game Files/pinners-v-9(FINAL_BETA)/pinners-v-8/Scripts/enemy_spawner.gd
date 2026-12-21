extends Node2D

@export var enemy_scene : PackedScene
@export var spawn_position : Vector2

var current_enemy: Area2D = null


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	demon_hit.died.connect(on_enemy_defeated)
	
	spawn_enemy()
	
	
func spawn_enemy():
	if current_enemy != null:
		return
	current_enemy = enemy_scene.instantiate()
	current_enemy.position = spawn_position
	add_child(current_enemy)
	#current_enemy.defeated.connect(on_enemy_defeated)

func on_enemy_defeated(enemy):
	if enemy != current_enemy:
		return
	current_enemy = null
	
	await get_tree().create_timer(randi_range(10,15)).timeout

	spawn_enemy()
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

	
	
	
	
			
		
	
		
