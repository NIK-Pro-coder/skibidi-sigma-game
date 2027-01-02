extends SpellProjectile

@onready var mesh: MeshInstance3D = %Mesh
@onready var collider: CollisionShape3D = %Collider

var speed := 0.0
var direction := Vector3.ZERO

func _create(power: float, projectile_speed: float) -> void:
  direction = (target - global_position).normalized()

  speed = 5.0 * projectile_speed
  
  var s_mesh := SphereMesh.new()
  s_mesh.radius = 0.2 * power
  s_mesh.height = 0.4 * power
  mesh.mesh = s_mesh
  
  var s_shape := SphereShape3D.new()
  s_shape.radius = 0.2 * power
  collider.shape = s_shape

func _physics_process(delta: float) -> void:
  velocity = direction * speed * delta * 60
  
  move_and_slide()
  
  if is_on_wall(): queue_free()
