extends Object
class_name SpellCompiler

static func _handle_element_rune(rune: ElementRune, spell: SpellData) -> void:
  if rune.element_type == SpellData.Elements.NORMAL: return
  
  if spell.element_1 == SpellData.Elements.NORMAL:
    spell.element_1 = rune.element_type
    return
    
  if spell.element_2 == SpellData.Elements.NORMAL:
    spell.element_2 = rune.element_type
    return
  
  spell.invalid = true
static func _handle_modifier_rune(rune: ModifierRune, spell: SpellData) -> void:
  match rune.changed_stat:
    SpellData.Stats.DAMAGE: spell.damage += rune.change_by
    SpellData.Stats.PROJ_SPD: spell.projectile_speed += rune.change_by
    SpellData.Stats.CHARGE: spell.chargeability += rune.change_by
    SpellData.Stats.HOMING_STR: spell.homing_strength += rune.change_by
    SpellData.Stats.PROJ_AMT: spell.projectile_amount += rune.change_by
    SpellData.Stats.LIFETIME: spell.lifetime += rune.change_by
    SpellData.Stats.ACCURACY: spell.accuracy += rune.change_by
static func _handle_spell_type_rune(rune: SpellTypeRune, spell: SpellData) -> void:
  pass

static func compile(runes: Array[RuneResource]) -> SpellData:
  var spell := SpellData.new()
  
  for i in runes:
    if i is ConditionRune: pass
    elif i is ElementRune: _handle_element_rune(i, spell)
    elif i is ModifierRune: _handle_modifier_rune(i, spell)
    elif i is SpellTypeRune: _handle_modifier_rune(i, spell)
    elif i is TargetRune: pass
    elif i is TriggerRune: pass
    
    if spell.invalid: break
  
  return spell
