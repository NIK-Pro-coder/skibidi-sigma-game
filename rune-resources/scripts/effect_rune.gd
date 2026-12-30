extends RuneResource
class_name EffectRune

@export var spell_effect: SpellData.Effects

func apply_rune(spell: SpellData) -> void:
  spell.spell_effects.push_back(spell_effect)
