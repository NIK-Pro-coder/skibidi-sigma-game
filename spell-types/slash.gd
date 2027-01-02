extends SpellProjectile

@onready var mesh: MeshInstance3D = %Mesh
@onready var shape: CollisionShape3D = %Shape
@onready var collision: Area3D = %Collision

func _create(power: float, projectile_speed: float) -> void:
  global_position.y += 0.625
  
  look_at(target)
  mesh.rotate_z(randf_range(-PI/2.0, PI/2.0))
  collision.rotation.z = mesh.rotation.z
  
  var delta := target - global_position
  
  global_position += delta.normalized() * min(4.0, delta.length())

func _physics_process(delta: float) -> void:
  pass

func on_pierce_end() -> void: pass
