extends StaticBody2D
class_name RuneBag

const BAGGED_RUNE = preload("uid://bgmkgxmx0gt2d")

@onready var spawnpoint: Marker2D = %Spawnpoint

var is_grabbing: bool = false

func add_rune(rune: RuneResource) -> void:
  var r: BaggedRune = BAGGED_RUNE.instantiate()
  r.rune = rune.duplicate()
  r.bag = self
  r.apply_central_impulse(Vector2.from_angle(randf_range(-PI, PI)))
  
  add_child(r)
  
  r.global_position = spawnpoint.global_position

func _ready() -> void:
  for i in range(29):
    add_rune(preload("uid://6flh8g55qr7d"))

func _on_rune_kill_body_entered(body: BaggedRune) -> void:
  body.queue_free()
  SignalBus.rune_dropped.emit(body.rune)
