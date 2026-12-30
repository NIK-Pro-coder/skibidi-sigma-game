extends RuneResource
class_name ElementRune

@export var element_type: SpellData.Elements

func apply_rune(spell: SpellData) -> void:
  spell.element_comps.push_back(element_type)
  
  if spell.element == SpellData.Elements.NORMAL:
    spell.element = element_type
    return
  
  if element_type in spell.element_comps.slice(0, -1):
    return
  
  for i in SpellData.ELEMENT_RECIPIES:
    if spell.element in i and element_type in i:
      spell.element = SpellData.ELEMENT_RECIPIES[i]
      return
  
  spell.element = SpellData.Elements.AMALGAMATION
