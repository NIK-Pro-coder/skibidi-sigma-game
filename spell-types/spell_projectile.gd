@abstract

extends CharacterBody3D
class_name SpellProjectile

var spell_data: SpellData
var target: Vector3

func create(spell: SpellData, to: Vector3) -> void:
  target = to
  spell_data = spell
  _create(spell.power, spell.projectile_speed, spell.homing_strength, spell.lifetime)

@abstract func _create(power: float, projectile_speed: float, homing_strength: float, lifetime: float) -> void
@abstract func _physics_process(delta: float) -> void
