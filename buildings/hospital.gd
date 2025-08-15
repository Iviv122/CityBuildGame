extends  Building
class_name Hospital 


func place(_score : Score) -> void:
	_score.addScore(-50)

func neighbour_react(_building : Building,_score : Score) -> void:
	if _building is House:
		_score.addScore(100)

func name() -> String:
	return "Hospital"
