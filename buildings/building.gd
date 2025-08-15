extends Resource 

class_name Building

@export var img: Texture2D 
@export var tip: String

# x,y
var dirs = [
	Vector2(-1,1),Vector2(0,1),Vector2(1,1),
	Vector2(-1,0),Vector2(1,0),
	Vector2(-1,-1),Vector2(0,-1),Vector2(1,-1)
	] 
		
func place(_score : Score) -> void:
	print("I was placed :D")
func name() -> String:
	return "Building"
func neighbour_react(_building : Building,_score : Score) -> void:
	return