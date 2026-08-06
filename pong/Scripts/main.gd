extends Node2D

@onready var ball: CharacterBody2D = $Ball
@onready var player_score: Label = $HUD/PlayerScore
@onready var cpu_score: Label = $HUD/CPUScore


func _on_ball_timer_timeout() -> void:
	ball.new_ball()


#Enter player area -> CPU scored
func _on_score_left_body_entered(body: Node2D) -> void:
	#CPU score +1
	Global.score[1] += 1
	cpu_score.text = str(Global.score[1])
	ball.new_ball()

#Enter CPU area -> Player Score
func _on_score_right_body_entered(body: Node2D) -> void:
	#Player score+1
	Global.score[0] += 1
	player_score.text = str(Global.score[0])
	ball.new_ball()
