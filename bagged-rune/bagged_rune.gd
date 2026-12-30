extends RigidBody2D
class_name BaggedRune

@onready var icon: Sprite2D = %Icon
@onready var rune_name: RichTextLabel = %RuneName

var rune: RuneResource
var bag: RuneBag

func _ready() -> void:
  if rune.texture: icon.texture = rune.texture
  rune_name.text = rune.name

var maintain_grab: bool = false
var snapped_to_slot: bool = false
var slot_snapped: RuneSlot

func _integrate_forces(_state: PhysicsDirectBodyState2D) -> void:
  var mpos := get_global_mouse_position()
  var hovered := (global_position - mpos).length_squared() < 200
  
  if Input.is_action_pressed("grab_rune"):
    if !bag.is_grabbing and hovered:
      bag.is_grabbing = true
      maintain_grab = true
      SignalBus.rune_drag_start.emit(rune)
  elif maintain_grab:
    bag.is_grabbing = false
    maintain_grab = false
    SignalBus.rune_drag_end.emit()
  
  if snapped_to_slot:
    rotation = 0
    linear_velocity = Vector2.ZERO
    global_position = slot_snapped.global_position + slot_snapped.size / 2.0
    if !maintain_grab and !slot_snapped.full:
      slot_snapped.full = true
      slot_snapped.rune = rune
      SignalBus.rune_slot_changed.emit()
  
  if maintain_grab:
    snapped_to_slot = false
    
    apply_torque(-rotation * 150)
    
    var min_dist: float = -1.0
    
    for i: RuneSlot in get_tree().get_nodes_in_group("rune_slot"):
      if i.full or !i.can_accept(rune): continue
      
      var slot_pos := i.global_position + i.size / 2.0
      var dist: float = max(abs(mpos.x - slot_pos.x), abs(mpos.y - slot_pos.y))
      
      if dist <= 16 and (dist < min_dist or min_dist < 0):
        min_dist = dist
        slot_snapped = i
        snapped_to_slot = true
    
    if !snapped_to_slot:
      if slot_snapped and slot_snapped.full:
        slot_snapped.full = false
        slot_snapped = null
        SignalBus.rune_slot_changed.emit()
      
      collision_mask = 2
      
      var dp := (get_global_mouse_position() + Vector2(0, -16)) - global_position
      apply_central_impulse(dp)
      
      linear_damp = max(0, (200 - dp.length()) / 20.0)
  else:
    linear_damp = 0
    collision_mask = 3
