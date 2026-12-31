extends SpellProjectile

@onready var path: Path3D = %Path

var things_hit: Array[Node3D] = []

func _create(power: float, projectile_speed: float) -> void:
  var enemies := get_tree().get_nodes_in_group("enemy")
  var last_pos := caster.global_position
  
  var idx: int = 0
  
  path.curve = path.curve.duplicate()
  
  path.curve.clear_points()
  path.curve.add_point(caster.global_position)

  while len(enemies) > 0:
    enemies.sort_custom(func(a: Enemy, b: Enemy):
      return a.global_position.distance_squared_to(last_pos) < b.global_position.distance_squared_to(last_pos)
    )

    var e: Enemy = enemies.pop_front()
    
    things_hit.append(e)

    last_pos = e.global_position
    path.curve.add_point(e.global_position)
    
    idx += 1
    
    if idx > piercing: break
  
  global_position = Vector3.ZERO

var to_hit := 0.0

func _physics_process(delta: float) -> void:
  path.curve.set_point_position(0, caster.global_position)
  
  to_hit -= delta
  
  if to_hit <= 0.0:
    to_hit += 2.5
    for i in things_hit: on_hit(i)
