extends CharacterBody2D


var speed := 3000
var direction: Vector2


func _physics_process(delta: float) -> void:
	direction = Input.get_vector("left", "right", "up", "down")
	velocity = speed * direction * delta
	if Input.is_action_just_pressed("interact"):
		print("interacting")
	move_and_slide()
