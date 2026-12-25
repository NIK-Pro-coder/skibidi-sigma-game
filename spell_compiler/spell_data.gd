extends Resource
class_name SpellData

enum Elements { NORMAL, FIRE, WATER, EARTH, AIR, LIGHT, DARK }
enum Types { MISSILE, EXPLOSION, SLASH, BEAM, BOMB, SMITE, CHAIN }
enum Targets { MOUSE, SELF, RANDOM, CLOSEST, LOW_HEALTH, HIGH_HEALTH }
enum Stats { ACCURACY, CHARGE, POWER, HOMING_STR, LIFETIME, PROJ_AMT, PROJ_SPD }
enum SpellEffects { DAMAGE, HEAL, CURSE, BLESS, FLING, PULL, CRUSH }
enum SpellFlags { PASSIVE }

var invalid: bool = false
var why_invalid: String

# Top-level spell info
@export var target_type: Targets
@export var spell_type: Types
@export var spell_effect: SpellEffects

# Element info
@export var element_1: Elements
@export var element_2: Elements

# On event info
@export var on_hit: SpellData
@export var on_expire: SpellData

# Flags
@export var passive: bool = false

# Stats
@export var power: float = 0.0
@export var projectile_speed: float = 0.0
@export var chargeability: float = 0.0
@export var homing_strength: float = 0.0
@export var projectile_amount: float = 0.0
@export var lifetime: float = 0.0
@export var accuracy: float = 0.0

func cast(p: Player) -> void:
  pass
