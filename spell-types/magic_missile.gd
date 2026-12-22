extends CharacterBody3D

const SPEED = 5.0
var direction := Vector3(0.0, -1.0, 0.0)

func _physics_process(delta: float) -> void:
  var vel := direction * SPEED * delta * 60
  
  velocity = vel

  move_and_slide()
  
  if velocity != vel:
    queue_free()
