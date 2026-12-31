extends SpellProjectile

@onready var mesh: MeshInstance3D = %Mesh
@onready var collision: CollisionShape3D = %Collision

var rad := 0.0
var max_rad := 0.0

func _create(power: float, projectile_speed: float, piercing: int) -> void:
  var s_mesh := SphereMesh.new()
  s_mesh.radius = 0.0
  s_mesh.height = 0.0
  mesh.mesh = s_mesh
  
  var s_shape := SphereShape3D.new()
  s_shape.radius = 0.0
  collision.shape = s_shape
  
  var pow_f := 1.0 + power / 5.0
  
  max_rad = 2.5 * pow_f
  rad = 0.0
  
  var spd_f := 1.0 + projectile_speed / 5.0
  
  lifetime_timer.start(lifetime_timer.wait_time / (10.0 * spd_f))
  
  global_position = target

func _physics_process(_delta: float) -> void:
  rad = rad * 0.9 + max_rad * 0.1
  
  (mesh.mesh as SphereMesh).radius = rad
  (mesh.mesh as SphereMesh).height = rad * 2.0
  
  (collision.shape as SphereShape3D).radius = rad

func _on_area_3d_body_entered(body: Node3D) -> void:
  something_hit.emit(body)
