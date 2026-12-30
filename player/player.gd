extends CharacterBody3D
class_name Player

const MOUSE_SENSITIVITY: float = 1.0

const SPEED: float = 5.0

const JUMP_STRENGTH: float = 17.0
const GRAVITY: float = 0.75

@export var scroll: SpellScroll

@onready var head: Node3D = %Head
@onready var spell_caster: SpellCaster = %SpellCaster

var forward: Vector3 = Vector3(0.0, 0.0, -1.0)

func _ready() -> void:
  Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
  var dir := Input.get_vector(
    "left", "right",
    "back", "forward"
  )
  
  var vel := (
    forward * dir.y + \
    Vector3(-forward.z, 0.0, forward.x) * dir.x
  ) * SPEED * delta * 60
  
  if Input.is_action_pressed("jump") and is_on_floor():
    velocity.y = JUMP_STRENGTH
  
  velocity = Vector3(vel.x, velocity.y - GRAVITY, vel.z)
  
  move_and_slide()

func _process(_delta: float) -> void:
  if Input.is_action_just_pressed("cast"):
    spell_caster.cast(scroll.spell, self)

func _unhandled_input(event: InputEvent) -> void:
  if event is InputEventMouseMotion:
    var y_rot: float = event.relative.x * -0.01 * MOUSE_SENSITIVITY
    
    rotate_y(y_rot)
    forward = forward.rotated(Vector3.UP, y_rot)

    head.rotate_x(event.relative.y * -0.01 * MOUSE_SENSITIVITY)
    head.rotation.x = clamp(head.rotation.x, -PI/2.0, PI/2.0)
