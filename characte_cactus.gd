extends CharacterBody2D


func _process(_delta: float):
	move_local_x(-0.2)    
	if position.x<0:
		position.x=810+randi_range(100, 200)
