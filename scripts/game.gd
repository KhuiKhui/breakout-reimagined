extends Node2D

@onready var score_mng = $ScoreManager
@onready var upgrade = $CanvasLayer/Upgrade

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if int(score_mng.text) >= score_mng.threshold:
		upgrade.show()
		get_tree().paused = true
		score_mng.threshold += score_mng.incre
