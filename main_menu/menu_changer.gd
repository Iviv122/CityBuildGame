extends Button

class_name MenuChanger

@export var switcher : MenuSwitcher
@export var target_scene : CanvasLayer 

func _pressed() -> void:
	switcher.change_scene(target_scene)
