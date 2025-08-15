extends Node2D

class_name  MenuSwitcher

@export var speed : float = 1
@export var offset_amount : float = 25
@export var wait : float = 1

var curroffset : float = 0
var init_offset : float = 0

@export var nodes : Array[CanvasLayer]
@export var working_scene : CanvasLayer


func close() -> void:
	for i in nodes:
		i.hide() 

func change_scene(nscene : CanvasLayer) -> void:
	
	hide_scene()
	await get_tree().create_timer(wait).timeout
	close()
	working_scene.offset.y = init_offset	
	working_scene = nscene
	working_scene.offset.y = offset_amount
	show_scene()

func hide_scene() -> void:
	curroffset = offset_amount
	pass

func show_scene() -> void:
	curroffset = init_offset 
	working_scene.show()
	pass

func _process(_delta):
	working_scene.offset.y = lerp(working_scene.offset.y,curroffset,speed*_delta)

func _ready() -> void:
	close()
	working_scene.show()
