extends CharacterBody3D

# --- Movement tuning ---
@export var walk_speed := 5.0
@export var sprint_speed := 8.0
## How quickly you reach full speed on the ground.
@export var ground_accel := 50.0
## How quickly you stop on the ground when no key is held.
@export var ground_friction := 40.0
## Steering while in the air (lower = floatier).
@export var air_accel := 15.0

# --- Jump tuning ---
@export var jump_velocity := 5.5
## Extra gravity while falling, so jumps feel less floaty.
@export var fall_gravity_multiplier := 1.8
## Releasing jump early cuts the jump short (variable jump height).
@export var jump_cut_multiplier := 0.5
## Grace period to still jump just after walking off a ledge.
@export var coyote_time := 0.12
## Pressing jump slightly before landing still counts.
@export var jump_buffer_time := 0.12

# --- Camera ---
@export var mouse_sensitivity := 0.25

var spawn_position: Vector3
var choc := 0

var _coyote_timer := 0.0
var _jump_buffer_timer := 0.0

@onready var camera_mount = $"camera mount"
@onready var choc_label: Label = $"../HUD/ChocLabel"


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	spawn_position = global_position
	_update_choc_label()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(deg_to_rad(-event.relative.x * mouse_sensitivity))
		camera_mount.rotate_x(deg_to_rad(-event.relative.y * mouse_sensitivity))
		camera_mount.rotation.x = clamp(
			camera_mount.rotation.x,
			deg_to_rad(-45.0),
			deg_to_rad(60.0)
		)
	# Esc frees the mouse, clicking recaptures it.
	elif event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _physics_process(delta: float) -> void:
	_apply_gravity(delta)
	_handle_jump(delta)
	_handle_movement(delta)

	move_and_slide()

	if global_position.y < -10.0:
		respawn()


func _apply_gravity(delta: float) -> void:
	if is_on_floor():
		return
	var gravity := get_gravity()
	if velocity.y < 0.0:
		gravity *= fall_gravity_multiplier
	velocity += gravity * delta


func _handle_jump(delta: float) -> void:
	if is_on_floor():
		_coyote_timer = coyote_time
	else:
		_coyote_timer -= delta

	if Input.is_action_just_pressed("ui_accept"):
		_jump_buffer_timer = jump_buffer_time
	else:
		_jump_buffer_timer -= delta

	if _jump_buffer_timer > 0.0 and _coyote_timer > 0.0:
		velocity.y = jump_velocity
		_jump_buffer_timer = 0.0
		_coyote_timer = 0.0

	# Let go of jump early for a short hop.
	if Input.is_action_just_released("ui_accept") and velocity.y > 0.0:
		velocity.y *= jump_cut_multiplier


func _handle_movement(delta: float) -> void:
	var input_dir := Input.get_vector("left_A", "right_D", "forward_W", "backward_S")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	var speed := sprint_speed if Input.is_physical_key_pressed(KEY_SHIFT) else walk_speed
	var target := direction * speed
	var horizontal := Vector2(velocity.x, velocity.z)
	var target_h := Vector2(target.x, target.z)

	var rate: float
	if not is_on_floor():
		rate = air_accel
	elif direction:
		rate = ground_accel
	else:
		rate = ground_friction

	horizontal = horizontal.move_toward(target_h, rate * delta)
	velocity.x = horizontal.x
	velocity.z = horizontal.y


func respawn() -> void:
	global_position = spawn_position
	velocity = Vector3.ZERO


func collect_choc() -> void:
	choc += 1
	_update_choc_label()


func _update_choc_label() -> void:
	if choc_label:
		choc_label.text = "Chocolates: %d" % choc


func _on_area_3d_body_entered(_body: Node3D) -> void:
	respawn()
