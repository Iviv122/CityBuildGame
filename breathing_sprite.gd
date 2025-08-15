extends Sprite2D

class_name BreathingSprite

@export var Speed : float = 3
@export var Scale : float = 0.2

var time_passed: float = 0.0

func _ready() -> void:
	time_passed += randf_range(0,10) 

func _process(delta: float) -> void:
	time_passed += delta*Speed
	scale.x = 1.0 + sin(time_passed) * Scale 
	scale.y = 1.0 + cos(time_passed) * Scale 
