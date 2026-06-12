extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 190.0
const JUMP_VELOCITY = -320.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	
			
	var direction := Input.get_axis("left", "right")
	if is_on_floor():
		if direction == 0:
			sprite.play("idol")
		else:
			sprite.play("run")
	else:
		sprite.play("rump")
	if direction <0:
		sprite.flip_h = true
	elif direction >0 :
		sprite.flip_h = false
	
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
