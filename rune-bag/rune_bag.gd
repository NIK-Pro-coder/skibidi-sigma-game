extends StaticBody2D
class_name RuneBag

const BAGGED_RUNE = preload("uid://bgmkgxmx0gt2d")

@onready var spawnpoint: Marker2D = %Spawnpoint

func add_rune(rune: RuneResource) -> void:
  var r: BaggedRune = BAGGED_RUNE.instantiate()
  r.rune = rune
  r.global_position = spawnpoint.global_position
  r.apply_central_impulse(Vector2.from_angle(randf_range(-PI, PI)))
  
  add_child(r)

func _ready() -> void:
  for i in range(29):
    add_rune(preload("uid://6flh8g55qr7d"))
