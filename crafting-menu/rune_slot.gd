extends Control
class_name RuneSlot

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
