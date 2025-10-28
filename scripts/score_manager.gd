extends Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "0"

@onready var upgrade = $"../CanvasLayer/Upgrade"
var threshold = 5000000
var incre = 2000
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
		


func _on_wave_wave_block_score(score: Variant) -> void:
	text = str(int(text) + score)
