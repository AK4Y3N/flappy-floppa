extends Node2D


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu/menu/main_menu.tscn")


func _on_back_button_mouse_entered() -> void:
	%PlayAudio.play()
