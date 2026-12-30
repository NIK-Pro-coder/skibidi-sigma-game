extends RuneResource
class_name ElementRune

@export var element_type: SpellData.Elements

func apply_rune(spell: SpellData) -> void:
  spell.element_comps.push_back(element_type)
  
  if spell.element == SpellData.Elements.NORMAL:
    spell.element = element_type
    return
  
  for i in SpellData.ELEMENT_RECIPIES:
    var is_correct := true
    
    if !spell.element in i:
      is_correct = false
    
    if !element_type in i:
      is_correct = false
    
    if is_correct:
      spell.element = SpellData.ELEMENT_RECIPIES[i]
  
  spell.element = SpellData.Elements.AMALGAMATION
