extends RichTextLabel

@onready var gett=DirAccess.open("user://")
@onready var pth=$"/root/ColorRect/LineEdit"

	


func _on_button_2_pressed() -> void:
	print("output")
	gett=DirAccess.open("user://"+pth.text)
	self.text=var_to_str(gett.get_directories())
