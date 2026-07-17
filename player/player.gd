extends AnimatedSprite2D

@export var speed = 200

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	var direction = Vector2.ZERO

	# Step 1: gather raw input into direction, same as before
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_down"):
		direction.y += 1
	if Input.is_action_pressed("move_up"):
		direction.y -= 1

	direction = direction.normalized()
	position += direction * speed * delta

	# Step 2: NOW decide animation + facing, based on the FINAL direction only
	if direction.length() > 0:
		play("walk")
	else:
		play("idle")

	# Step 3: only touch flip_h if there's horizontal movement,
	# so pure up/down movement doesn't reset facing
	if direction.x > 0:
		flip_h = false
	elif direction.x < 0:
		flip_h = true
