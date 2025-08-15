extends HBoxContainer 

class_name  BuildingPalette

@export var options : Array[BuildingContainer]
@export var cursor : Cursor

func _ready():
	for i in options:
		var a : Building_Select = Building_Select.new()
		a.building = i.duplicate()
		a.placer = cursor 
		add_child(a) 