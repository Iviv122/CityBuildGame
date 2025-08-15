extends Button

class_name Building_Select

var placer : Cursor = null 
var building: BuildingContainer = null;

func _ready():
	icon = building.building.img
	vertical_icon_alignment = VERTICAL_ALIGNMENT_TOP 
	icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	text = str(building.amount)
	tooltip_text = building.building.tip

func _process(_delta) -> void:
	if building.amount == 0:
		disabled = true
	text = str(building.amount)
func _pressed() -> void:
	placer.building = building 
