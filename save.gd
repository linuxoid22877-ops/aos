extends Button
@onready var txt=$"../TextEdit"
@onready var pth=$"../LineEdit"
var savp=0
var sav=0

func _on_pressed() -> void:
	if not pth.text==null:
		
		savp="user://"+pth.text
		
		sav=FileAccess.open(savp, FileAccess.WRITE)
		sav.store_string(txt.text)
	
