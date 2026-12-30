extends RuneResource
class_name ConditionRune

enum Conditions {
  ON_HIT,
  ON_EXPIRE
}

@export var condition_type: Conditions

func apply_rune(spell: SpellData) -> void: pass
