extends Resource
class_name SpellData

enum Elements { NORMAL, FIRE, WATER, EARTH, AIR, LIGHT, DARK }
enum Types { MISSILE, EXPLOSION, SLASH, BEAM, BOMB, SMITE, CHAIN }
enum Targets { MOUSE, SELF, RANDOM }
enum Stats { ACCURACY, CHARGE, DAMAGE, HOMING_STR, LIFETIME, PROJ_AMT, PROJ_SPD }

var invalid: bool = false
var why_invalid: String

@export var target_type: Targets
@export var spell_type: Types

@export var element_1: Elements
@export var element_2: Elements

@export var on_hit: SpellData
@export var on_expire: SpellData

@export var damage: float = 1.0
@export var projectile_speed: float = 300.0
@export var chargeability: float = 0.0
@export var homing_strength: float = 0.0
@export var projectile_amount: float = 1.0
@export var lifetime: float = 0.5
@export var accuracy: float = 1.0

func cast(p: Player) -> void:
  pass
