extends Node

func window(scene):
	add_child(load(scene).instantiate())
