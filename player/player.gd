extends CharacterBody3D
class_name Player

const MOUSE_SENSITIVITY: float = 1.0

const SPEED: float = 5.0

@onready var camera: Camera3D = %Camera

var forward: Vector3 = Vector3(0.0, 0.0, -1.0)

func _ready() -> void:
  Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
  var dir := Input.get_vector(
    "left", "right",
    "back", "forward"
  )
  
  velocity = (
    forward * dir.y + \
    Vector3(-forward.z, 0.0, forward.x) * dir.x
  ) * SPEED * delta * 60
  
  move_and_slide()

func _unhandled_input(event: InputEvent) -> void:
  if event is InputEventMouseMotion:
    var y_rot: float = event.relative.x * -0.01 * MOUSE_SENSITIVITY
    
    camera.rotation.y += y_rot
    forward = forward.rotated(Vector3.UP, y_rot)

    camera.rotation.x += event.relative.y * -0.01 * MOUSE_SENSITIVITY
    camera.rotation.x = clamp(camera.rotation.x, -PI/2.0, PI/2.0)
