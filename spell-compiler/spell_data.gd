extends Resource
class_name SpellData

enum Effects { DAMAGE, BLESS, CRUSH, CURSE, FLING, HEAL, PULL }
enum Elements {
  # Base Elements
  NORMAL,
  AIR,
  DARK,
  EARTH,
  FIRE,
  LIGHT,
  WATER,
  
  # Combos
  SMOKE,
  DUST,
  PLASMA,
  UNK_1,
  VAPOR,
  OBSIDIAN,
  CURSED_FLAMES,
  DUALITY,
  POISON,
  COALS,
  UNK_2,
  PLANT,
  UNK_3,
  STEAM,
  UNK_4,
  
  AMALGAMATION,
}
enum Flags { PASSIVE }
enum Modifiers { ACCURACY, CHARGE, HOMING, LIFETIME, POWER, PIERCING, PROJ_AMT, PROJ_SPD }
enum Targets { MOUSE, CLOSEST, HIGH_HEALTH, LOW_HEALTH, RANDOM, SELF }
enum Types { MISSILE, BEAM, BOMB, CHAIN, EXPLOSION, SLASH, SMITE }

const ELEMENT_RECIPIES: Dictionary[Array, Elements] = {
  [Elements.AIR, Elements.DARK]: Elements.SMOKE,
  [Elements.AIR, Elements.EARTH]: Elements.DUST,
  [Elements.AIR, Elements.FIRE]: Elements.PLASMA,
  [Elements.AIR, Elements.LIGHT]: Elements.UNK_1,
  [Elements.AIR, Elements.WATER]: Elements.VAPOR,
  [Elements.DARK, Elements.EARTH]: Elements.OBSIDIAN,
  [Elements.DARK, Elements.FIRE]: Elements.CURSED_FLAMES,
  [Elements.DARK, Elements.LIGHT]: Elements.DUALITY,
  [Elements.DARK, Elements.WATER]: Elements.POISON,
  [Elements.EARTH, Elements.FIRE]: Elements.COALS,
  [Elements.EARTH, Elements.LIGHT]: Elements.UNK_2,
  [Elements.EARTH, Elements.WATER]: Elements.PLANT,
  [Elements.FIRE, Elements.LIGHT]: Elements.UNK_3,
  [Elements.FIRE, Elements.WATER]: Elements.STEAM,
  [Elements.LIGHT, Elements.WATER]: Elements.UNK_4,
}

const PROJECTILES: Dictionary[Types, PackedScene] = {
  Types.MISSILE: preload("uid://btcmd0nekjrog")
}

@export_category("Main Info")
@export var spell_types: Array[Types]
@export var spell_effects: Array[Effects]

@export_category("Element Info")
@export var element: Elements
@export var element_comps: Array[Elements]

@export_category("On Events")
@export var on_hit: SpellData
@export var on_expire: SpellData

@export_category("Stats")
@export var power: float = 0.0
@export var projectile_speed: float = 0.0
@export var chargeability: float = 0.0
@export var homing_strength: float = 0.0
@export var projectile_amount: float = 0.0
@export var lifetime: float = 0.0
@export var accuracy: float = 0.0
@export var piercing: float = 0.0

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

func cast(p: Player) -> void:
  for t in spell_types:
    var proj: SpellProjectile = PROJECTILES[t].instantiate()
    
    p.get_tree().get_root().add_child(proj)
    
    proj.global_position = p.global_position
    proj.create(self, get_target_mouse(p))

func debug_print() -> void:
  print("spell types: ", spell_types.map(func(x): return "%s (%d)" % [Types.keys()[x], x]))
  print("spell effects: ", spell_effects.map(func(x): return "%s (%d)" % [Effects.keys()[x], x]))
  
  print("element: ", "%s (%d)" % [Elements.keys()[element], element])
  print("element components: ", element_comps.map(func(x): return "%s (%d)" % [Elements.keys()[x], x]))
  
  print("on hit: ", on_hit)
  print("on expire: ", on_expire)

  print("power: ", power)
  print("projectile_speed: ", projectile_speed)
  print("chargeability: ", chargeability)
  print("homing_strength: ", homing_strength)
  print("projectile_amount: ", projectile_amount)
  print("lifetime: ", lifetime)
  print("accuracy: ", accuracy)
