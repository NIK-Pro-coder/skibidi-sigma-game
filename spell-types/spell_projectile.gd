@abstract

extends CharacterBody3D
class_name SpellProjectile

var spell_data: SpellData
var target: Vector3
var caster: SpellCaster

@warning_ignore("unused_signal")
signal something_hit(what: Node3D)

var lifetime_timer := Timer.new()

func _ready() -> void:
  lifetime_timer.autostart = true
  lifetime_timer.timeout.connect(queue_free)
  
  add_child(lifetime_timer)

func create(from: SpellCaster, spell: SpellData, to: Vector3) -> void:
  caster = from
  target = to
  spell_data = spell
  
  lifetime_timer.start(5.0 + spell.lifetime)
  
  _create(
    spell.power,
    spell.projectile_speed,
    int(spell.piercing)
  )

@abstract func _create(power: float, projectile_speed: float, piercing: int) -> void
@abstract func _physics_process(delta: float) -> void
