extends KinematicBody

const SPEED = 8.0
const MOUSE_SENS = 0.2

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		rotation_degrees.y -= event.relative.x * MOUSE_SENS
		$Pivot.rotation_degrees.x -= event.relative.y * MOUSE_SENS
		$Pivot.rotation_degrees.x = clamp($Pivot.rotation_degrees.x, -90, 90)
	if event.is_action_pressed("ui_cancel"):
		if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _physics_process(delta):
	var move = Vector3.ZERO
	if Input.is_key_pressed(KEY_W):
		move.z -= 1
	if Input.is_key_pressed(KEY_S):
		move.z += 1
	if Input.is_key_pressed(KEY_A):
		move.x -= 1
	if Input.is_key_pressed(KEY_D):
		move.x += 1

	move = move.normalized() if move.length() > 0 else move
	move = move.rotated(Vector3.UP, rotation.y)

	transform.origin += move * SPEED * delta
