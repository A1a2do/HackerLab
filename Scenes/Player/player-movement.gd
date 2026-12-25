extends CharacterBody3D

@export var SPEED := 5.5
@export var JUMP_VELOCITY := 5.5
@export var mouse_senv := 0.002

@onready var cam : Camera3D = $Camera3D

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	if GameManager.has_checkpoint:
		global_position = GameManager.last_checkpoint_pos

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	# Mouse Movement
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_senv)
		cam.rotate_x(-event.relative.y * mouse_senv)
		cam.rotation.x = clamp(cam.rotation.x, deg_to_rad(-85), deg_to_rad(85))

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	move_and_slide()

func die() -> void:
	get_tree().call_deferred("reload_current_scene")
