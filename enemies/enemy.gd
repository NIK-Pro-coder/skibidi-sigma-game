extends CharacterBody3D
class_name Enemy

@onready var health_bar: ProgressBar = %HealthBar

@export var max_health: float = 10.0
var health: float = 0.0

func _ready() -> void:
  health = max_health
  health_bar.max_value = max_health

func _process(_delta: float) -> void:
  health_bar.value = health
  if health == 0: queue_free()
