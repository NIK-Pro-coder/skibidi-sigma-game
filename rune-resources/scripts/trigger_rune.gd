extends RuneResource
class_name TriggerRune

enum Triggers {
  NEXT_X2,
  NEXT_X3,
  NEXT_X10,
  NEXT_2,
  NEXT_3
}

@export var trigger_type: Triggers

func apply_rune(_spell: SpellData) -> void: pass
