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

func compile_spell() -> void:
  print(type_radial)
  print(element_radial)
  print(effect_radial)
  print(modifier_radial)
  print(condition_radial)
