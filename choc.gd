extends Area3D

## How far up/down the chocolate floats (in meters).
@export var bob_height := 0.15
## How fast it bobs (cycles per second).
@export var bob_speed := 1.5
## How fast it spins (degrees per second). Set to 0 to disable.
@export var spin_speed := 90.0

var _start_y := 0.0
var _time := 0.0
var _collected := false


func _ready() -> void:
	_start_y = position.y
	# Random offset so multiple chocolates don't bob in perfect sync.
	_time = randf() * TAU
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	_time += delta
	position.y = _start_y + sin(_time * bob_speed * TAU) * bob_height
	rotate_y(deg_to_rad(spin_speed) * delta)


func _on_body_entered(body: Node3D) -> void:
	if _collected or not body.has_method("collect_choc"):
		return
	_collected = true
	body.collect_choc()
	queue_free()
