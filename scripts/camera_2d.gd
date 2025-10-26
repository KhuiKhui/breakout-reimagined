extends Camera2D

@export var strength = 30.0
@export var fade = 5.0
var rng = RandomNumberGenerator.new()

var shake_strength = 0.0

func applyShake():
	shake_strength = strength

func randomOffset():
	return Vector2(rng.randf_range(-shake_strength, shake_strength), rng.randf_range(-shake_strength, shake_strength))
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if shake_strength > 0:
		shake_strength = lerpf(shake_strength, 0, fade*delta)
		
		offset = randomOffset()
		
	


func _on_wave_wave_block_hit() -> void:
	applyShake()
	
