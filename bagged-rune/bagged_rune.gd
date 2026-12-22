extends RigidBody2D
class_name BaggedRune

@onready var icon: Sprite2D = %Icon

var rune: RuneResource
var bag: RuneBag

func _ready() -> void:
  icon.texture = rune.texture

var maintain_grab: bool = false
var snapped_to_slot: bool = false
var slot_snapped: RuneSlot

func _physics_process(delta: float) -> void:
  var mpos := get_global_mouse_position()
  var hovered := (global_position - mpos).length_squared() < 150
  
  if Input.is_action_pressed("grab_rune"):
    if !bag.is_grabbing and hovered:
      bag.is_grabbing = true
      maintain_grab = true
  elif maintain_grab:
    bag.is_grabbing = false
    maintain_grab = false
  
  if snapped_to_slot:
    rotation = 0
    global_position = slot_snapped.global_position + slot_snapped.size / 2.0
    if !maintain_grab:
      slot_snapped.full = true
      slot_snapped.rune = rune
  
  if maintain_grab:
    snapped_to_slot = false
    
    var min_dist: float = -1.0
    
    for i: RuneSlot in get_tree().get_nodes_in_group("rune_slot"):
      if i.full: continue
      
      var slot_pos := i.global_position + i.size / 2.0
      var dist := (mpos - slot_pos).length_squared()
      
      if dist <= 256 and (dist < min_dist or min_dist < 0):
        min_dist = dist
        slot_snapped = i
        snapped_to_slot = true
    
    if !snapped_to_slot:
      if slot_snapped:
        slot_snapped.full = false
        slot_snapped = null
      
      collision_mask = 2
      
      var dp := get_global_mouse_position() - global_position
      apply_central_impulse(dp * delta * 60)
      
      linear_damp = max(0, (200 - dp.length()) / 20.0)
  else:
    linear_damp = 0
    collision_mask = 3
