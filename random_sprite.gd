extends Sprite2D 

class_name RandomSprite

@export var sprites : Array[Texture2D]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.texture = sprites.pick_random()

