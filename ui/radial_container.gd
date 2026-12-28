@tool

extends Container
class_name RadialContainer

@export var inner_radius: float = 0.0

func get_child_max_size() -> float:
  var child_size := 0.0
  
  for i: Control in get_children():
    if !i.visible: continue
    
    var sx := i.size.x / 2.0
    var sy := i.size.y / 2.0
    
    child_size = max(child_size, sqrt(sx * sx + sy * sy)) # Assume these are circular

  return child_size

func get_visible_children() -> int:
  return len(get_children().filter(func(x): return x.visible))

func get_offset_mult() -> float:
  var off_mult := get_child_max_size() * .75
  var v_c := get_visible_children()
  if v_c <= 2:
      off_mult *= (v_c - 1.0)
  else:
      off_mult *= 1.0 + (v_c - 2.0) / 3.0
  
  off_mult = max(off_mult, inner_radius)
  
  return off_mult

func position_children() -> void:
  var center_pos := size / 2.0

  var c_idx := 0
  
  var off_mult := get_offset_mult()
    
  for i: Control in get_children():
    if !i.visible: continue
    
    var rad = c_idx / float(get_visible_children()) * PI * 2.0
    
    var offset := Vector2.from_angle(rad) * off_mult
    
    i.position = center_pos + offset - i.size / 2.0
    
    c_idx += 1

func _get_minimum_size() -> Vector2:
  return Vector2(2, 2) * (get_offset_mult() + get_child_max_size())

func _notification(what: int) -> void:
  if what == NOTIFICATION_SORT_CHILDREN:
    get_child_max_size()
    position_children()

func _draw() -> void:
  if Engine.is_editor_hint():
    draw_circle(global_position + size / 2.0, get_offset_mult(), Color.GREEN, false)
    draw_circle(global_position + size / 2.0, inner_radius, Color.ORANGE, false)
    var side_len := get_offset_mult() + get_child_max_size()
    draw_rect(Rect2(
      global_position + size / 2.0 - Vector2.ONE * side_len,
      Vector2.ONE * side_len * 2.0
    ), Color.RED, false)

func _process(_delta: float) -> void:
  queue_sort()
  queue_redraw()
