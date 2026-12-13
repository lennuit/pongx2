class_name PlayerScore extends Label
var score:int = 0
func player_add_score()->void:
	score +=1
	text = "SCORE: " + str(score)
