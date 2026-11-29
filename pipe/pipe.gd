extends Area2D

@onready var player = get_node("/root/Game/Player")

signal point_scored(points)

signal death_started
signal death_finished

var speed: int = 200

func _process(delta: float) -> void:
	position.x -= speed * delta

func _on_body_entered(body: Node2D) -> void:
	player.can_jump = false
	death_started.emit()
	%PlayDeath.play()


func _on_pipeslayer_area_entered(area: Area2D) -> void:
	queue_free()


func _on_score_area_body_entered(body: Node2D) -> void:
	point_scored.emit(1)


func _on_play_death_finished() -> void:
	death_finished.emit()
