extends CharacterBody2D

var jump_power: int = 500
var can_jump: bool = true

func _physics_process(delta: float) -> void:
	movement(delta)

func movement(delta):
	velocity += delta * get_gravity()
	var vel = clampf(velocity.y, -500, 700)
	position.y += vel * delta
	
	var jump = Input.is_action_just_pressed("Jump")
	if jump && can_jump:
		velocity.y = -(jump_power)
