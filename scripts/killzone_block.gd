extends Killzone

func _on_body_entered(body):
	if body.name == "Block": 
		
		print("AAAAAAAAAAAAAAA")
		body.velocity = Vector2.ZERO
		get_tree().reload_current_scene()
