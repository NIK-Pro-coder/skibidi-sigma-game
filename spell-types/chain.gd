extends SpellProjectile

@onready var path: Path3D = %Path

var enemies: Array[Node] = []

var spd := 0.0

func _create(power: float, projectile_speed: float) -> void:
  enemies = get_tree().get_nodes_in_group("enemy")
  
  spd = 15.0

func _physics_process(delta: float) -> void:
  velocity = (target - global_position).normalized() * spd * delta * 60
  
  move_and_slide()

func _on_area_3d_body_entered(body: Node3D) -> void:
  on_hit(body)
  enemies.sort_custom(func(a: Enemy, b: Enemy):
    return (
      a.global_position.distance_squared_to(global_position) < 
      b.global_position.distance_squared_to(global_position))
  )
  enemies.pop_front()
  
  if len(enemies) == 0:
    queue_free()
    return
  
  target = (enemies[0] as Node3D).global_position
