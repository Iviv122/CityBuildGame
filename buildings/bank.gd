extends Building 

class_name Bank 

func place(_score : Score) -> void:
	pass

func neighbour_react(_building : Building,_score : Score) -> void:
	if _building is not Bank:
			_score.addScore(100)
func name() -> String:
	return "Bank"
