extends RuneResource
class_name ModifierRune

@export var changed_stat: SpellData.Modifiers

func apply_rune(spell: SpellData) -> void:
  match changed_stat:
    SpellData.Modifiers.POWER: spell.power += 1.0
    SpellData.Modifiers.PROJ_SPD: spell.projectile_speed += 1.0
    SpellData.Modifiers.CHARGE: spell.chargeability += 1.0
    SpellData.Modifiers.HOMING: spell.homing_strength += 1.0
    SpellData.Modifiers.PROJ_AMT: spell.projectile_amount += 1.0
    SpellData.Modifiers.LIFETIME: spell.lifetime += 1.0
    SpellData.Modifiers.ACCURACY: spell.accuracy += 1.0
    SpellData.Modifiers.PIERCING: spell.piercing += 1.0
