extends StaticBody2D
class_name RuneBag

const BAGGED_RUNE = preload("uid://bgmkgxmx0gt2d")

@onready var spawnpoint: Marker2D = %Spawnpoint

var is_grabbing: bool = false

func add_rune(rune: RuneResource) -> void:
  var r: BaggedRune = BAGGED_RUNE.instantiate()
  r.rune = rune.duplicate()
  r.bag = self
  r.apply_central_impulse(Vector2.from_angle(randf_range(-PI, PI)))
  
  add_child(r)
  
  r.global_position = spawnpoint.global_position

func _ready() -> void:
  for i in [
    "uid://blwrq6b66w3ek",
    "uid://5pueh12d267f",
    
    "uid://bkoccjocelkp6",
    "uid://nc7qc5vueie7",
    "uid://olxm1vm08vp",
    "uid://di3vyt6sg57m5",
    "uid://bn10rukhotcdq",
    "uid://b8h4ofpwgs0nm",
    
    "uid://c7m7yad2wj61k",
    "uid://b52xewqr6scj",
    "uid://42dv3tvp1612",
    "uid://bvflscy4mjljr",
    "uid://dj4tahmcef5l6",
    "uid://bqygx5gv35gh2",
    "uid://6flh8g55qr7d",
    
    "uid://dolemg37xme6d",
    "uid://blf0abfg6txds",
    "uid://bb3sjhwrcl3vh",
    "uid://cvgyq4jfn2jhh",
    "uid://7j6wvvtpg4qy",
    "uid://72jbuk11q5dp",
    
    "uid://du1sgsfg6vd7c",
    "uid://cvy2q5v2la61e",
    "uid://c5x4ntvpq2r2l",
    "uid://dv7xil6oaknk6",
    "uid://c38l6l7u7ypb3",
    
    "uid://bgstlmjlx2gm1",
    "uid://hj2f0260r1ug",
    "uid://clux0tpxnvk2f",
    "uid://htegju8ljwwc",
    "uid://chssd8x0evrru",
    "uid://bt7365o3f8onm",
    
    "uid://d148y6wa8opy0",
  ]:
    add_rune(load(i))

func _on_rune_kill_body_entered(body: BaggedRune) -> void:
  body.queue_free()
  if body.maintain_grab:
    is_grabbing = false
  SignalBus.rune_dropped.emit(body.rune)
