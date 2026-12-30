extends SpellProjectile

var speed := 5.0
var direction := Vector3.ZERO

func _create(power: float, projectile_speed: float, piercing: int) -> void:
  direction = (target - global_position).normalized()

  speed += projectile_speed

func _physics_process(delta: float) -> void:
  velocity = direction * speed * delta * 60
  
  move_and_slide()
  
  if is_on_wall(): queue_free()

func _on_enemy_hit_body_entered(enemy: Enemy) -> void:
  something_hit.emit(enemy)
  queue_free()
