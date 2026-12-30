extends SpellProjectile

@onready var mesh: MeshInstance3D = %Mesh
@onready var collider: CollisionShape3D = %Collider

var speed := 0.0
var direction := Vector3.ZERO

func _create(power: float, projectile_speed: float, piercing: int) -> void:
  direction = (target - global_position).normalized()

  var spd_f := 1.0 + projectile_speed / 5.0

  speed = 5.0 * spd_f
  
  var pow_f := 1.0 + power / 5.0
  
  var s_mesh := SphereMesh.new()
  s_mesh.radius = 0.2 * pow_f
  s_mesh.height = 0.4 * pow_f
  mesh.mesh = s_mesh
  
  var s_shape := SphereShape3D.new()
  s_shape.radius = 0.2 * pow_f
  collider.shape = s_shape

func _physics_process(delta: float) -> void:
  velocity = direction * speed * delta * 60
  
  move_and_slide()
  
  if is_on_wall(): queue_free()

func _on_enemy_hit_body_entered(enemy: Enemy) -> void:
  something_hit.emit(enemy)
  queue_free()
