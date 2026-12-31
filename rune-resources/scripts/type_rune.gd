extends RuneResource
class_name TypeRune

@export var spell_type: SpellData.Types

func apply_rune(spell: SpellData) -> void:
  spell.spell_types.push_back(spell_type)
