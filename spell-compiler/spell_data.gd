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

const PROJECTILES: Dictionary[Types, PackedScene] = {
  Types.MISSILE: preload("uid://btcmd0nekjrog")
}

var invalid: bool = false
var why_invalid: String

@export_group("Main Info")
@export var spell_types: Array[Types]
@export var spell_effects: Array[Effects]

@export_group("Elements")
@export var element_1: Elements
@export var element_2: Elements

@export_group("On Events")
@export var on_hit: SpellData
@export var on_expire: SpellData

@export_group("Flags")
@export var passive: bool = false

@export_group("Stats")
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
  
