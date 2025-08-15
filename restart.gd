extends Button

class_name Restarter 

func _pressed() -> void:
	get_tree().reload_current_scene()