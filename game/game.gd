extends Node2D

var score = 0

func _on_timer_timeout() -> void:
	spawn_pipe()


func spawn_pipe():
	var new_pipe = preload("res://pipe/pipe.tscn").instantiate()
	%PathFollow2D.progress_ratio = randf()
	new_pipe.global_position = $%PathFollow2D.global_position
	new_pipe.point_scored.connect(add_score)
	add_child(new_pipe)
	

func add_score(points):
	score += points
	$ScoreLabel.text = str("Score: ", score)
