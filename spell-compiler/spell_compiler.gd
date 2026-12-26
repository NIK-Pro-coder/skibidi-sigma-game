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
  spell.why_invalid = "Too many elements"
static func _handle_modifier_rune(rune: ModifierRune, spell: SpellData) -> void:
  match rune.changed_stat:
    SpellData.Modifiers.POWER: spell.power += rune.change_by
    SpellData.Modifiers.PROJ_SPD: spell.projectile_speed += rune.change_by
    SpellData.Modifiers.CHARGE: spell.chargeability += rune.change_by
    SpellData.Modifiers.HOMING: spell.homing_strength += rune.change_by
    SpellData.Modifiers.PROJ_AMT: spell.projectile_amount += rune.change_by
    SpellData.Modifiers.LIFETIME: spell.lifetime += rune.change_by
    SpellData.Modifiers.ACCURACY: spell.accuracy += rune.change_by
static func _handle_spell_type_rune(rune: TypeRune, spell: SpellData) -> void:
  if spell.spell_type != SpellData.Types.MISSILE:
    spell.invalid = true
    spell.why_invalid = "Too many spell types"
    return
  
  spell.spall_type = rune.spell_type
  spell.spell_projectile = rune.spell_projectile
static func _handle_target_type_rune(rune: TargetRune, spell: SpellData) -> void:
  if spell.target_type != SpellData.Targets.MOUSE:
    spell.invalid = true
    spell.why_invalid = "Too many target types"
    return
  
  spell.target_type = rune.target_type
static func _handle_trigger_rune(rune: TriggerRune) -> void:
  match rune.trigger_type:
    TriggerRune.Triggers.NEXT_X2: extra_trigger[0] += 1
    TriggerRune.Triggers.NEXT_X3: extra_trigger[0] += 2
    TriggerRune.Triggers.NEXT_X10: extra_trigger[0] += 9
    TriggerRune.Triggers.NEXT_2:
      extra_trigger[0] += 1
      extra_trigger[1] += 1
    TriggerRune.Triggers.NEXT_3:
      extra_trigger[0] += 1
      extra_trigger[1] += 1
      extra_trigger[2] += 1 
static func _handle_spell_effect_rune(rune: EffectRune, spell: SpellData) -> void:
  if spell.spell_effect != SpellData.Effects.DAMAGE:
    spell.invalid = false
    spell.why_invalid = "Too many spell effects"
    return
  
  spell.spell_effect = rune.spell_effect
static func _handle_flag_rune(rune: FlagRune, spell: SpellData) -> void:
  var key: String = str(SpellData.Flags.keys()[rune.set_flag]).to_lower()
  
  if spell[key]:
    spell.invalid = true
    spell.why_invalid = "Already set %s" % key
    return
  
  spell[key] = true

static var extra_trigger: Array[int] = []

static func compile(runes: Array[RuneResource]) -> SpellData:
  var spell := SpellData.new()
  
  # Double length so trigger runes do not error out
  for i in runes:
    extra_trigger.push_back(0)
    extra_trigger.push_back(0)
  
  for i in range(len(runes)):
    var rune := runes[i]
    
    for l in range(extra_trigger.pop_front() + 1):
      if rune is ElementRune: _handle_element_rune(rune, spell)
      elif rune is ModifierRune: _handle_modifier_rune(rune, spell)
      elif rune is TypeRune: _handle_spell_type_rune(rune, spell)
      elif rune is TargetRune: _handle_target_type_rune(rune, spell)
      elif rune is TriggerRune: _handle_trigger_rune(rune)
      elif rune is EffectRune: _handle_spell_effect_rune(rune, spell)
      elif rune is FlagRune: _handle_flag_rune(rune, spell)
      elif rune is ConditionRune:
        var next := runes.slice(i + 1)
        var nested := compile(next)
        
        match rune.condition_type:
          ConditionRune.Conditions.ON_HIT: spell.on_hit = nested
          ConditionRune.Conditions.ON_EXPIRE: spell.on_expire = nested
        
        if nested.invalid:
          spell.invalid = true
          spell.why_invalid = nested.why_invalid
        
        return spell
    
    if spell.invalid: break
  
  return spell
