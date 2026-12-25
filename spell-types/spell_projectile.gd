extends CharacterBody3D

const SPEED = 5.0
var direction := Vector3(0.0, -1.0, 0.0)

@warning_ignore_start("unused_parameter")
func _init(power: float, projectile_speed: float, chargeability: float, homing_strength: float, projectile_amount: float, lifetime: float, accuracy: float) -> void:
  pass
func _physics_process(delta: float) -> void:
  pass
@warning_ignore_restore("unused_parameter")
