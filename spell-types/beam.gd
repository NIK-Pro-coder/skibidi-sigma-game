extends SpellProjectile

@onready var mesh: MeshInstance3D = %Mesh
@export var collider: CollisionShape3D

var length := 0.0
var speed := 15.0

func _create(power: float, projectile_speed: float, piercing: int) -> void:
  reparent(caster)
  look_at(target)
  
  var c_mesh := CylinderMesh.new()
  c_mesh.height = 0.001
  mesh.mesh = c_mesh
  
  var c_shape := CylinderShape3D.new()
  c_shape.height = 0.001
  collider.shape = c_shape

func _physics_process(delta: float) -> void:
  length += delta * speed
  
  (mesh.mesh as CylinderMesh).height = length
  (collider.shape as CylinderShape3D).height = length
  
  collider.position.z = -length / 2.0
  mesh.position.z = collider.position.z

func _on_area_3d_body_entered(body: Node3D) -> void:
  something_hit.emit(body)
