extends Control
@onready var move_1=$"Button"
@onready var x=$"LineEdit2"
@onready var y=$"LineEdit"
@onready var z=$"result"
var X=0
var Y=0
var Z=0
@onready var mlt=$"act/mul"
@onready var pls=$"act/plus"
@onready var min=$"act/min"
@onready var div=$"act/div"
var act="plus"

func _process(_delta: float):
	X=str_to_var(x.text)
	Y=str_to_var(y.text)
	if mlt.is_pressed():
		Z=X*Y
		z.text=var_to_str(Z)
	if div.is_pressed():
		if Y>0 or Y<0:	
			Z=X/Y
			z.text=var_to_str(Z)
		else:
			z.text="Error!"
	if min.is_pressed():
		Z=X-Y
		z.text=var_to_str(Z)
	if pls.is_pressed():
		Z=X+Y
		z.text=var_to_str(Z)

func _input(event):
	if move_1.is_pressed() and event is InputEventMouseMotion:
		position.x+=event.relative.x
		position.y+=event.relative.y


func _on_button_2_pressed() -> void:
	queue_free()
