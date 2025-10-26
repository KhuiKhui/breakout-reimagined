extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var button = Button.new()
	if get_tree().paused:
		button.text = "Pause"
	else:
		button.text = "Resume"
	button.pressed.connect(_button_pressed)
	add_child(button)

func _button_pressed():
	get_tree().paused = !get_tree().paused
