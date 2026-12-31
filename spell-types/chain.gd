extends SpellProjectile

@onready var path: Path3D = %Path

func _create(power: float, projectile_speed: float) -> void:
  var enemies := get_tree().get_nodes_in_group("enemy")
  
  var idx: int = 0
  
  path.curve = path.curve.duplicate()
  
  path.curve.clear_points()
  path.curve.add_point(caster.global_position)

  for i: Enemy in enemies:
    path.curve.add_point(i.global_position)
    
    idx += 1
    
    if idx > piercing: break
  
  global_position = Vector3.ZERO
  
func _physics_process(delta: float) -> void:
  pass
