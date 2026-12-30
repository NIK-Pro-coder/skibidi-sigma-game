extends Control

const RUNE_SLOT = preload("uid://dquk77hn4ujy5")

@onready var rune_bag: RuneBag = %RuneBag
@onready var rune_bag_marker: Control = %RuneBagMarker

@onready var type_radial: RadialContainer = %TypeRadial
@onready var element_radial: RadialContainer = %ElementRadial
@onready var effect_radial: RadialContainer = %EffectRadial
@onready var modifier_radial: RadialContainer = %ModifierRadial
@onready var condition_radial: RadialContainer = %ConditionRadial

@export var editing_scroll: SpellScroll

func _process(_delta: float) -> void:
  if rune_bag.global_position != rune_bag_marker.global_position:
    rune_bag.global_position = rune_bag_marker.global_position

func _ready() -> void:
  load_scroll(editing_scroll) # TODO: This is for debug, remove this
  SignalBus.rune_slot_changed.connect(compile_spell)

func load_scroll(scroll: SpellScroll) -> void:
  editing_scroll = scroll
  
  for i in type_radial.get_children(): i.queue_free()
  for i in element_radial.get_children(): i.queue_free()
  for i in effect_radial.get_children(): i.queue_free()
  for i in modifier_radial.get_children(): i.queue_free()
  for i in condition_radial.get_children(): i.queue_free()
  
  for i in range(scroll.max_conditions):
    var r: RuneSlot = RUNE_SLOT.instantiate()
    r.accept_type = RuneSlot.RuneTypes.CONDITIONS
    condition_radial.add_child(r)
  
  for i in range(scroll.max_elements):
    var r: RuneSlot = RUNE_SLOT.instantiate()
    r.accept_type = RuneSlot.RuneTypes.ELEMENTS
    element_radial.add_child(r)
  
  for i in range(scroll.max_effects):
    var r: RuneSlot = RUNE_SLOT.instantiate()
    r.accept_type = RuneSlot.RuneTypes.EFFECTS
    effect_radial.add_child(r)
  
  for i in range(scroll.max_modifiers):
    var r: RuneSlot = RUNE_SLOT.instantiate()
    r.accept_type = RuneSlot.RuneTypes.MODIFIERS
    modifier_radial.add_child(r)
  
  for i in range(scroll.max_types):
    var r: RuneSlot = RUNE_SLOT.instantiate()
    r.accept_type = RuneSlot.RuneTypes.TYPES
    type_radial.add_child(r)

func compile_spell() -> void:
  editing_scroll.type_radial.clear()
  for i: RuneSlot in type_radial.get_children():
    if i.full: editing_scroll.type_radial.push_back(i.rune)
  
  editing_scroll.effect_radial.clear()
  for i: RuneSlot in effect_radial.get_children():
    if i.full: editing_scroll.effect_radial.push_back(i.rune)
  
  editing_scroll.element_radial.clear()
  for i: RuneSlot in element_radial.get_children():
    if i.full: editing_scroll.element_radial.push_back(i.rune)
  
  editing_scroll.condition_radial.clear()
  for i: RuneSlot in condition_radial.get_children():
    if i.full: editing_scroll.condition_radial.push_back(i.rune)
  
  editing_scroll.modifier_radial.clear()
  for i: RuneSlot in modifier_radial.get_children():
    if i.full: editing_scroll.modifier_radial.push_back(i.rune)
  
  editing_scroll.compile_spell()
