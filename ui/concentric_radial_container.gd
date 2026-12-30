@tool

extends Container
class_name ConcentricRadialContainer

@export_range(-180, 180, 0.1, "radians_as_degrees") var angle_add := 0.0

func sort_radial() -> void:
  var min_rad := 0.0
  var angle_off := 0.0
  for i in get_children():
    if i is RadialContainer:
      if !i.visible or i.get_visible_children() < 1: continue
      
      i.inner_radius = min_rad
      i.angle_offset = angle_off
      i.size = Vector2.ZERO
      
      angle_off += angle_add
            
      var sz: Vector2 = i.get_minimum_size()
      
      i.position = (size - sz) / 2.0

      min_rad = i.get_offset_mult() + i.get_child_max_size() * 2.0

func _get_minimum_size() -> Vector2:
  var ms := Vector2.ZERO
  
  for i in get_children():
    if i is RadialContainer:
      if !i.visible or i.get_visible_children() < 1: continue
      
      var sz: Vector2 = i.get_minimum_size()
      
      if sz.x > ms.x: ms.x = sz.x
      if sz.y > ms.y: ms.y = sz.y
      
  return ms

func _notification(what: int) -> void:
  if what == NOTIFICATION_SORT_CHILDREN:
    sort_radial()

func _process(delta: float) -> void:
  queue_sort()
