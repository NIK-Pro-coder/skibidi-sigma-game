extends SpellProjectile

@onready var mesh: MeshInstance3D = %Mesh
@export var collider: CollisionShape3D

var length := 0.0
var speed := 15.0

func _create(power: float, projectile_speed: float, homing_strength: float, lifetime: float, piercing: int) -> void:
  reparent(caster)
  look_at(target)

func _physics_process(delta: float) -> void:
  length += delta * speed
  
  (mesh.mesh as CylinderMesh).height = length
  (collider.shape as CylinderShape3D).height = length
  
  collider.position.z = -length / 2.0
  mesh.position.z = collider.position.z

func _on_area_3d_body_entered(body: Node3D) -> void:
  something_hit.emit(body)
