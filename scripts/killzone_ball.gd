extends Killzone

func _on_body_entered(body):
	if body.name == "Ball":
		body.die()
