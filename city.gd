extends Node2D

class_name City

@export var score : Score = null

@export var width: int = 15
@export var height: int = 15

@export var CellSize: int = 64
@export var EmptyTile: PackedScene = null
@export var mountains: Mountain = null


var nodes: Array[Building]
var nodesSprite: Array[Node2D]

func _ready() -> void:
	nodes.resize(width * height)
	nodesSprite.resize(width * height)

	## place grass block or smth
	initBg()

	# mountains
	setCell(3,3,mountains)
	setCell(10,9,mountains)
	setCell(6, 10,mountains)

func initBg() -> void:
	for i in range(height):
		for j in range(width):
			var a = EmptyTile.instantiate()
			a.position = getCellPos(i,j)

			add_child(a)


func getCell(x: int, y: int) -> Building:
	return nodes[y * width + x]

func removeCell(x: int, y: int) -> void:
	nodes[y * width + x] = null
	nodesSprite[y * width + x].queue_free()

func getCellPos(x: int, y: int) -> Vector2:
	return Vector2(x * CellSize + CellSize/2, y * CellSize + CellSize/2)

func setCell(x: int, y: int, build: Building):
	nodes[y * width + x] = build

	var a: Sprite2D = Sprite2D.new()
	a.texture = build.img
	a.position = Vector2(x * CellSize+ CellSize/2, y * CellSize + CellSize/2)

	nodesSprite[y * width + x] = a

	add_child(a)
	build.place(score)
	for dir in build.dirs:
		var b = getCell(x+dir.x,y+dir.y)
		if b:
			build.neighbour_react(b,score)
