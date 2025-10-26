extends Area2D
class_name Block


signal block_hit
signal block_score(score)
func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		
		on_hit()
		
	if body.name == "Projectile":
		print("FUCK")
		on_hit()

func on_hit():
	
	block_hit.emit()
	queue_free()
