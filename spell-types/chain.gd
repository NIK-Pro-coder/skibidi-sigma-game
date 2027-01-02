extends SpellProjectile

@onready var path: Path3D = %Path
@onready var trail: Trail3D = %Trail

var enemies: Array[Node] = []
var spd := 0.0

func _create(power: float, projectile_speed: float) -> void:
  enemies = get_tree().get_nodes_in_group("enemy")
  
  var spd_f := 1.0 + projectile_speed / 5.0
  
  spd = 60.0 * spd_f
  
  var pow_f := 1.0 + power / 5.0
  
  trail.width = 0.1 * pow_f

func _physics_process(delta: float) -> void:
  trail.emitting = len(enemies) > 0 and piercing >= 0
  
  if len(enemies) == 0:
    return
  
  velocity = (target - global_position).normalized() * spd * delta * 60
  
  move_and_slide()
  
  if is_on_wall(): enemies = []

func on_pierce_end() -> void: pass

func _on_area_3d_body_entered(body: Node3D) -> void:
  on_hit(body)
  enemies.sort_custom(func(a: Enemy, b: Enemy):
    return (
      a.global_position.distance_squared_to(global_position) < 
      b.global_position.distance_squared_to(global_position))
  )
  enemies.pop_front()
  
  if len(enemies) == 0 or piercing < 0:
    return
  
  target = (enemies[0] as Node3D).global_position
