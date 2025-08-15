extends Node2D

class_name Cursor

@export var building: BuildingContainer = null;
@export var city_node: City = null;
@export var sprite: Sprite2D;
@export var placeParticle: PackedScene;

var is_empty: bool = false
var X: int
var Y: int

func boundaryCheck() -> bool:
	if X < 0 || X >= city_node.width:
		print("out of bounds by X")
		return false;
	if Y < 0 || Y >= city_node.height:
		print("out of bounds by Y")
		return false;

	return true

func place() -> void:
	if !boundaryCheck():
		return;
	if !is_empty:
		print("Can't place used")
		return ;
	if building != null:
		city_node.setCell(X, Y, building.building.duplicate())
		playParticles(Vector2(X * 64 + 32, Y * 64 + 32))
		building.amount-=1
		if building.amount == 0:
			building = null

	else:
		print("No buildings chosen")

func demolish() -> void:
	if !boundaryCheck():
		return;

	if is_empty:
		print("Nothing to remove")
		return ;
	city_node.removeCell(X, Y)

func playParticles(pos: Vector2) -> void:
	var _particle: GPUParticles2D = placeParticle.instantiate()
	_particle.position = pos
	_particle.rotation = global_rotation
	_particle.emitting = true
	get_tree().current_scene.add_child(_particle)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("place"):
		place()
	if event.is_action_pressed("demolish"):
		demolish()

func _process(_delta: float) -> void:
	var mousePos = get_global_mouse_position()
	X = int(mousePos.x / 64)
	Y = int(mousePos.y / 64)
	
	var newX: int = X * 64
	var newY: int = Y * 64

	if X < 0 || X >= city_node.width:
		# hide
		global_position = Vector2(-64, -64)
		return ;
	if Y < 0 || Y >= city_node.height:
		# hide
		global_position = Vector2(-64, -64)
		return ;


	global_position = Vector2(newX, newY)

	if city_node.getCell(X, Y) == null:
		sprite.modulate = Color(1, 1, 1)
		is_empty = true
	else:
		sprite.modulate = Color(1, 0, 0)
		is_empty = false
