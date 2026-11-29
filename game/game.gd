extends Node2D

var score = 0

func _on_timer_timeout() -> void:
	spawn_pipe()

func spawn_pipe():
	var new_pipe = preload("res://pipe/pipe.tscn").instantiate()
	%PathFollow2D.progress_ratio = randf()
	new_pipe.global_position = $%PathFollow2D.global_position
	new_pipe.point_scored.connect(add_score)
	new_pipe.death_started.connect(stop_music)
	new_pipe.death_finished.connect(death_screen)
	add_child(new_pipe)


func add_score(points):
	score += points
	$ScoreLabel.text = str("Score: ", score)

func stop_music():
	$Music.stop()

func death_screen():
	get_tree().paused = true
	$DeathScreen.visible = true


func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu/main_menu.tscn")


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
