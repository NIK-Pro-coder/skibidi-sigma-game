extends Control

const RUNE_SLOT = preload("uid://dquk77hn4ujy5")

@onready var rune_bag: RuneBag = %RuneBag
@onready var rune_bag_marker: Control = %RuneBagMarker
@onready var rune_slots: GridContainer = %RuneSlots

func _ready() -> void:
  for i in range(30):
    var r := RUNE_SLOT.instantiate()
    rune_slots.add_child.call_deferred(r)

func _process(_delta: float) -> void:
  if rune_bag.global_position != rune_bag_marker.global_position:
    rune_bag.global_position = rune_bag_marker.global_position

func _on_button_pressed() -> void:
  var runes: Array[RuneResource] = []
  
  for i: RuneSlot in rune_slots.get_children():
    if i.full: runes.push_back(i.rune)
  
  SpellCompiler.compile(runes)
