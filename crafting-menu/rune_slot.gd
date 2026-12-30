extends Control
class_name RuneSlot

const NOT_ACCEPT_ALPHA: float = 0.25

var full: bool = false
var rune: RuneResource

enum RuneTypes {
    CONDITIONS,
    EFFECTS,
    ELEMENTS,
    FLAGS,
    MODIFIERS,
    TARGETS,
    TYPES,
}

@export var accept_type: RuneTypes

func can_accept(possible: RuneResource) -> bool:
  match accept_type:
    RuneTypes.CONDITIONS: return possible is ConditionRune
    RuneTypes.EFFECTS: return possible is EffectRune
    RuneTypes.ELEMENTS: return possible is ElementRune
    RuneTypes.FLAGS: return possible is FlagRune
    RuneTypes.MODIFIERS: return possible is ModifierRune
    RuneTypes.TARGETS: return possible is TargetRune
    RuneTypes.TYPES: return possible is TypeRune

  return false

func _ready() -> void:
  SignalBus.rune_drag_start.connect(func(r):
    if can_accept(r):
      modulate.a = 1.0
    else:
      modulate.a = NOT_ACCEPT_ALPHA
  )
  SignalBus.rune_drag_end.connect(func():
    modulate.a = 1.0
  )
