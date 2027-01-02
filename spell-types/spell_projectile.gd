@abstract

extends CharacterBody3D
class_name SpellProjectile

var spell_data: SpellData
var target: Vector3
var caster: SpellCaster

signal something_hit(what: Node3D)

var lifetime_timer := Timer.new()
var piercing: int = 0

func _ready() -> void:
  lifetime_timer.autostart = true
  lifetime_timer.timeout.connect(queue_free)
  
  add_child(lifetime_timer)

func create(from: SpellCaster, spell: SpellData, to: Vector3) -> void:
  caster = from
  target = to
  spell_data = spell
  
  piercing = int(spell.piercing)
  
  lifetime_timer.start(5.0 + spell.lifetime)
  
  _create(
    1.0 + spell.power / 5.0,
    1.0 + spell.projectile_speed / 5.0,
  )

@abstract func _create(power: float, projectile_speed: float) -> void
@abstract func _physics_process(delta: float) -> void

var can_hit_more := true

func on_pierce_end() -> void:
  queue_free()

func on_hit(what: Node3D) -> void:
  if can_hit_more: something_hit.emit(what)
  
  piercing -= 1
  
  if piercing == -1:
    can_hit_more = false
    on_pierce_end()
