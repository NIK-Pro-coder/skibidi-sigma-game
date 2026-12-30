extends Resource
class_name SpellScroll

@export var max_types: int = 0
@export var max_elements: int = 0
@export var max_effects: int = 0
@export var max_modifiers: int = 0
@export var max_conditions: int = 0

var type_radial: Array[TypeRune] = []
var element_radial: Array[ElementRune] = []
var effect_radial: Array[EffectRune] = []
var modifier_radial: Array[ModifierRune] = []
var condition_radial: Array[ConditionRune] = []

@export var spell: SpellData

func compile_spell() -> void:
  spell = SpellData.new()
  
  for i in type_radial:
    i.apply_rune(spell)
  
  for i in element_radial:
    i.apply_rune(spell)
  
  for i in effect_radial:
    i.apply_rune(spell)
  
  for i in modifier_radial:
    i.apply_rune(spell)
  
  for i in condition_radial:
    i.apply_rune(spell)

  spell.debug_print()

func cast(p: Player) -> void:
  # TODO: Create projectiles
  # TODO: Apply effects
  # TODO: Apply element
  # TODO: Apply stats
  # TODO: Process conditions
  
  pass
