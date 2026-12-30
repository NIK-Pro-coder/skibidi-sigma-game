extends SpellProjectile

@onready var lifetime_timer: Timer = %LifetimeTimer

var speed := 5.0
var direction := Vector3.ZERO

func _ready() -> void:
  lifetime_timer.timeout.connect(queue_free)

func _create(power: float, projectile_speed: float, homing_strength: float, lifetime: float, piercing: int) -> void:
  speed += projectile_speed
  direction = (target - global_position).normalized()
  lifetime_timer.start(5.0 + lifetime)

func _physics_process(delta: float) -> void:
  velocity = direction * speed * delta * 60
  
  move_and_slide()
  
  if is_on_wall(): queue_free()

func _on_enemy_hit_body_entered(enemy: Enemy) -> void:
  something_hit.emit(enemy)
  queue_free()
