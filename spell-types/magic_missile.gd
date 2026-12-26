extends SpellProjectile


var speed := 5.0
var direction := Vector3.ZERO

func _create(power: float, projectile_speed: float, homing_strength: float, lifetime: float, piercing: int) -> void:
  speed += projectile_speed
  direction = (target - global_position).normalized()

func _physics_process(delta: float) -> void:
  velocity = direction * speed * delta * 60
  
  move_and_slide()
  
  if is_on_wall(): queue_free()
