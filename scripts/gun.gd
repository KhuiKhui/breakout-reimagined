extends Node2D

func _ready() -> void:
	var proj = preload("res://scenes/projectile.tscn").instantiate()
	add_child(proj)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

#func _on_timer_timeout() -> void:
	#show()
