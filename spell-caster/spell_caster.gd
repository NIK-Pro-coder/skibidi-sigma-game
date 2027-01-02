extends Node3D
class_name SpellCaster

const PROJECTILES: Dictionary[SpellData.Types, PackedScene] = {
  SpellData.Types.MISSILE: preload("uid://btcmd0nekjrog"),
  SpellData.Types.BEAM: preload("uid://k4oaxxry1qn7"),
  SpellData.Types.CHAIN: preload("uid://cwdx1s76jwahg"),
  SpellData.Types.EXPLOSION: preload("uid://dwy7gea0d2u24"),
  SpellData.Types.SLASH: preload("uid://dqs5r4e46ux7j"),
}

func get_target_mouse(p: Player) -> Vector3:
  var mouse_pos := p.get_viewport().get_mouse_position()
  var camera := p.get_viewport().get_camera_3d()
  var origin := camera.project_ray_origin(mouse_pos)
  var dir := camera.project_ray_normal(mouse_pos)

  var to_pos := origin + dir * 1e6
  var query := PhysicsRayQueryParameters3D.create(origin, to_pos, 0b101)
  var space_state := camera.get_world_3d().direct_space_state
  var result := space_state.intersect_ray(query)
  return result.position if "position" in result else to_pos

func cast(spell: SpellData, p: Player) -> void:
  var target_pos := get_target_mouse(p)
  
  for t in spell.spell_types:
    var proj: SpellProjectile = PROJECTILES[t].instantiate()
    
    p.get_tree().get_root().add_child(proj)
    
    proj.global_position = p.global_position
    proj.create(self, spell, target_pos)
    
    proj.something_hit.connect(print)
