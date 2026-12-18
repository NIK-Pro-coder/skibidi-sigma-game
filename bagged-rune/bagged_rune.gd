extends RigidBody2D
class_name BaggedRune

@onready var icon: Sprite2D = %Icon

var rune: RuneResource

func _ready() -> void:
  icon.texture = rune.texture

var hovered: bool = false
var maintain_grab: bool = false

func _physics_process(delta: float) -> void:
  if (hovered or maintain_grab):
    collision_mask = 2
    
    if Input.is_action_pressed("grab_rune"):
      maintain_grab = true
    else:
      maintain_grab = false
    
    var dp := get_global_mouse_position() - global_position
    apply_central_impulse(dp * delta * 60)
    
    linear_damp = max(0, (200 - dp.length()) / 20.0)
  else:
    linear_damp = 0
    collision_mask = 3

func _on_mouse_entered() -> void:
  if Input.is_action_pressed("grab_rune"): return
  hovered = true
func _on_mouse_exited() -> void: hovered = false
