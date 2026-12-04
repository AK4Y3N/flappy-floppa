extends Node2D

var can_shrink: bool = true
var shrink_speed: int = 3


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://game/game.tscn")

func _on_exit_pressed() -> void:
	get_tree().quit()
	
	
func _physics_process(delta: float) -> void:
	floppa_dancing(delta)

func floppa_dancing(delta):
	%Flop.rotation += 1 * delta
	
	if %Flop.scale.y >= 0.75:
		can_shrink = true
	elif %Flop.scale.y <= 0.25:
		can_shrink = false

	if can_shrink:
		%Flop.scale.y -= delta * shrink_speed
	else:
		%Flop.scale.y += delta * shrink_speed


func _on_play_mouse_entered() -> void:
	%PlayAudio.play()


func _on_exit_mouse_entered() -> void:
	%PlayAudio.play()


func _on_skins_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu/skin/skins.tscn")
