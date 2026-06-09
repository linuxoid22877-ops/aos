extends Button


func _on_pressed() -> void:
	add_child(load("res://windows/calculator.tscn").instantiate())
