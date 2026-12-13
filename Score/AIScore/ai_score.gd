class_name AIScore extends Label
var score:int = 0
func ai_add_score()->void:
	score +=1
	text = "SCORE: " + str(score)
