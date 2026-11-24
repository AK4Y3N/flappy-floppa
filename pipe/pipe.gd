extends Area2D

@onready var player = get_node("/root/Game/Player")
@onready var Score = get_node("/root/Game/Score")

var speed: int = 200

func _process(delta: float) -> void:
	position.x -= speed * delta

func _on_body_entered(body: Node2D) -> void:
	player.can_jump = false


func _on_pipeslayer_area_entered(area: Area2D) -> void:
	queue_free()


func _on_score_area_body_entered(body: Node2D) -> void:
	
