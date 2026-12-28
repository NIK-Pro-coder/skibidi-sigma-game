extends Control

@onready var rune_bag: RuneBag = %RuneBag
@onready var rune_bag_marker: Control = %RuneBagMarker

func _process(_delta: float) -> void:
  if rune_bag.global_position != rune_bag_marker.global_position:
    rune_bag.global_position = rune_bag_marker.global_position

func _on_button_pressed() -> void:
  var runes: Array[RuneResource] = []
  
  # TODO: Read spell from radials
  
  var spell := SpellCompiler.compile(runes)
  
  print("invalid: ", spell.invalid)
  print("reason: ", spell.why_invalid)
  
  print("target type: ", spell.target_type)
  print("spell type: ", spell.spell_type)
  print("spell effect: ", spell.spell_effect)
  
  print("element 1: ", spell.element_1)
  print("element 2: ", spell.element_2)
  
  print("on hit: ", spell.on_hit)
  print("on expire: ", spell.on_expire)

  print("passive: ", spell.passive)

  print("power: ", spell.power)
  print("projectile_speed: ", spell.projectile_speed)
  print("chargeability: ", spell.chargeability)
  print("homing_strength: ", spell.homing_strength)
  print("projectile_amount: ", spell.projectile_amount)
  print("lifetime: ", spell.lifetime)
  print("accuracy: ", spell.accuracy)
