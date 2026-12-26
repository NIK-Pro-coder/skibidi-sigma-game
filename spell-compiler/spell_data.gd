extends Resource
class_name SpellData

enum Effects { DAMAGE, BLESS, CRUSH, CURSE, FLING, HEAL, PULL }
enum Elements { NORMAL, AIR, DARK, EARTH, FIRE, LIGHT, WATER }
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
@export var target_type: Targets
@export var spell_type: Types
@export var spell_effect: Effects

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

func cast(p: Player) -> void:
  var proj: SpellProjectile = PROJECTILES[spell_type].instantiate()
  
  p.get_tree().get_root().add_child(proj)
  
  proj.global_position = p.global_position
  proj.create(self, p.global_position + Vector3(0, -100, 0))
  
