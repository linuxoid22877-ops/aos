extends CharacterBody2D

func _process(_delta: float):
	if Input.is_action_pressed("jump") and is_on_floor():
		
		velocity.y-=3000  
	if not is_on_floor():
		
		velocity.y+=9
	move_and_slide()
	
func _input(event):
	if event is InputEventScreenTouch:
		velocity.y-=3000 


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name=="cactus":
		get_tree().change_scene_to_file("res://desk.tscn")
