extends  Building
class_name House

func place(_score : Score) -> void:
	_score.addScore(100)
func neighbour_react(_building : Building,_score : Score) -> void:
	pass	
func name() -> String:
	return "House"
