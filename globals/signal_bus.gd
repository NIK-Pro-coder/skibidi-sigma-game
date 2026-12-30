extends Node

@warning_ignore_start("unused_signal")
signal rune_dropped(rune: RuneResource)

signal rune_drag_start(rune: RuneResource)
signal rune_drag_end

signal rune_slot_changed
@warning_ignore_restore("unused_signal")
