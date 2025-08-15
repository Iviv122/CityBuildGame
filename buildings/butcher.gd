extends Building 

class_name Butchery

var has_hospital : bool
var houseNeighbours = 0

func place(_score : Score) -> void:
	has_hospital = false

func gotLicense(_score : Score):
	_score.addScore(houseNeighbours*100)

func neighbour_react(_building : Building,_score : Score) -> void:
	if _building is Hospital:
		has_hospital = true
		gotLicense(_score)
		return;
	if _building is House:
		if has_hospital:
			_score.addScore(100)
		else:
			houseNeighbours+=1

func name() -> String:
	return "Butchery"
