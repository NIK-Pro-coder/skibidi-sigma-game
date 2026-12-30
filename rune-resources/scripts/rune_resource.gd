@abstract

extends Resource
class_name RuneResource

@export var name: String
@export_multiline() var description: String

@export var texture: Texture2D

@abstract func apply_rune(spell: SpellData) -> void
