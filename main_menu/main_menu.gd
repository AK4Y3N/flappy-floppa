extends Node2D


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://game/game.tscn")


func _on_exit_pressed() -> void:
	get_tree().quit()
	
	
func _physics_process(delta: float) -> void:
	
	if %Flop.scale.y <= 0.75 && %Flop.scale.y>= 0.25:
		%Flop.scale.y -= delta*1
	else:
		%Flop.scale.y += delta*1
