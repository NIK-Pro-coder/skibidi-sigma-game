extends CharacterBody3D

const SPEED = 5.0
var direction := Vector3(0.0, -1.0, 0.0)

func _physics_process(delta: float) -> void:
  velocity = direction * SPEED * delta * 60

  move_and_slide()
  
  if is_on_wall():
    queue_free()
