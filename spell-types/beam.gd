extends SpellProjectile

@onready var mesh: MeshInstance3D = %Mesh
@export var collider: CollisionShape3D

var length := 0.0
var speed := 0.0

func _create(power: float, projectile_speed: float, piercing: int) -> void:
  reparent(caster)
  look_at(target)
  
  var spd_f := 1.0 + projectile_speed / 5.0
  
  speed = 15.0 * spd_f

  var pow_f := 1.0 + power / 5.0
  
  var c_mesh := CylinderMesh.new()
  c_mesh.height = 0.001
  c_mesh.top_radius = 0.2 * pow_f
  c_mesh.bottom_radius = 0.2 * pow_f
  mesh.mesh = c_mesh
  
  var c_shape := CylinderShape3D.new()
  c_shape.height = 0.001
  c_shape.radius = 0.2 * pow_f
  collider.shape = c_shape

func _physics_process(delta: float) -> void:
  length += delta * speed
  
  (mesh.mesh as CylinderMesh).height = length
  (collider.shape as CylinderShape3D).height = length
  
  collider.position.z = -length / 2.0
  mesh.position.z = collider.position.z

func _on_area_3d_body_entered(body: Node3D) -> void:
  something_hit.emit(body)
