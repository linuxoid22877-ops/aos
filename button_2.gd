extends Button
@onready var txt=$"../TextEdit"
var sav=0
@onready var pth=$"../LineEdit"
var savp=0
func _on_pressed() -> void:
	if not pth.text==null:
		savp="user://"+pth.text
		if FileAccess.file_exists(savp):	
			sav=FileAccess.open(savp, FileAccess.READ)
			txt.text=sav.get_as_text()
	
