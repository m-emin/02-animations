extends AnimatedSprite2D

@export var speed: int = 200
const DOUBLE_TAP_WINDOW: int = 300

var last_press_time: Dictionary = {}
var is_running: bool = false

func _ready() -> void:
	pass

func _check_double_tap(action: String) -> bool:
	# If there is no input action, return false
	if not Input.is_action_just_pressed(action):
		return false
		
	# Initalize now on input activation
	var now: int = Time.get_ticks_msec()
	
	# Initalize last as the timestamp from this key's PREVIOUS press (if it exists).
	var last: int = last_press_time.get(action, -DOUBLE_TAP_WINDOW)
	
	# Overwrite last as now, so the NEXT press has an up-to-date comparison point
	last_press_time[action] = now
	
	# now = timestamp of THIS press, last = timestamp of the PREVIOUS press.
	return (now - last) < DOUBLE_TAP_WINDOW

func _process(delta: float) -> void:
	var direction = Vector2.ZERO
	
	for action in ["move_right", "move_left", "move_up", "move_down"]:
		# If _check_double_tap returns true, set is_running to true
		if _check_double_tap(action):
			is_running = true
			
		# Map directions to respected action
		if Input.is_action_pressed(action):
			# match works like a switch case, e.g. case 1 -> "move_right" pressed -> assign += 1
			match action:
				"move_right": direction.x += 1
				"move_left": direction.x -= 1
				"move_down": direction.y += 1
				"move_up": direction.y -= 1
				
		# If input key is released, set is_running to false
		elif Input.is_action_just_released(action):
			is_running = false

	direction = direction.normalized()
	
	# If is_running is true, set speed to x2, else regular speed
	var current_speed: float = speed * 2.0 if is_running else float(speed)
	
	position += direction * current_speed * delta

	if is_running and direction.length() > 0:
		play("run")
	elif direction.length() > 0:
		play("walk")
	else:
		play("idle")

	if direction.x > 0:
		flip_h = false
	elif direction.x < 0:
		flip_h = true
