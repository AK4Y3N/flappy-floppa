extends Node2D

func _on_timer_timeout() -> void:
	spawn_pipe()


func spawn_pipe():
	var new_pipe = preload("res://pipe/pipe.tscn").instantiate()
	%PathFollow2D.progress_ratio = randf()
	new_pipe.global_position = $%PathFollow2D.global_position
	add_child(new_pipe)
