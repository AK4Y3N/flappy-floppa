extends Node2D

@onready var player = get_node("/root/Game/Player")

var is_dead: bool = false

var score = 0

func _on_timer_timeout() -> void:
	spawn_pipe()
func spawn_pipe():
	var new_pipe = preload("res://pipe/pipe.tscn").instantiate()
	%PathFollow2D.progress_ratio = randf()
	new_pipe.global_position = $%PathFollow2D.global_position
	new_pipe.point_scored.connect(add_score)
	new_pipe.player_died.connect(player_died)
	add_child(new_pipe)


func add_score(points):
	if is_dead:
		return
	
	score += points
	$ScoreLabel.text = str("Score: ", score)
func save():
	var save_data = {
		"best_score": score
	}
	
	var file = FileAccess.open("user://save/save.json", FileAccess.WRITE)
	file.store_string(JSON.stringify(save_data))
	file.close()


func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu/main_menu.tscn")
func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func player_died():
	if is_dead:
		return
	
	is_dead = true
	$Music.stop()
	player.can_jump = false
	%PlayDeath.play()
func _on_death_area_body_entered(body: Node2D) -> void:
	player_died()
func _on_play_death_finished() -> void:


	get_tree().paused = true
	$DeathScreen.visible = true
