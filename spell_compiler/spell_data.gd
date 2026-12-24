extends Resource
class_name SpellData

enum Elements { NORMAL, FIRE, WATER, EARTH, AIR, LIGHT, DARK }
enum Types { MISSILE, EXPLOSION, SLASH, BEAM, BOMB, SMITE, CHAIN }
enum Targets { MOUSE, SELF, RANDOM }
enum Stats { ACCURACY, CHARGE, POWER, HOMING_STR, LIFETIME, PROJ_AMT, PROJ_SPD }
enum SpellEffects { DAMAGE, HEAL, CURSE, BLESS, FLING, PULL, CRUSH }

var invalid: bool = false
var why_invalid: String

@export var target_type: Targets
@export var spell_type: Types
@export var spell_effect: SpellEffects

@export var element_1: Elements
@export var element_2: Elements

@export var on_hit: SpellData
@export var on_expire: SpellData

@export var power: float
@export var projectile_speed: float
@export var chargeability: float
@export var homing_strength: float
@export var projectile_amount: float
@export var lifetime: float
@export var accuracy: float

func cast(p: Player) -> void:
  pass
