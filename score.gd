extends Label 

class_name Score

@export var winScore : int
@export var winScreen : CanvasLayer 
# actual score
var count
# text
var current_count 

func _ready() -> void:
	count = 0 
	current_count = 0	
	text = str(current_count).pad_zeros(9)
	label_settings.font_color = Color.WHITE

	winScreen.hide()

func addScore(delta : int):
	count += delta
	if count >= winScore:
		label_settings.font_color = Color.GREEN
		winScreen.show()

func _process(_delta: float) -> void:
	if current_count > count:
		current_count -= 10
	elif current_count < count:
		current_count += 10


	text = str(current_count).pad_zeros(9) + "/" +str(winScore).pad_zeros(9)
