extends RichTextLabel
@onready var txt=$"../TextEdit"
func _process(delta: float) -> void:
	self.text=txt.text
