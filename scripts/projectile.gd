extends CharacterBody2D

var flicker_timer: Timer
@onready var collision_shape = $CollisionShape2D
func _ready():
	# Create and configure timer
	flicker_timer = Timer.new()
	add_child(flicker_timer)
	flicker_timer.one_shot = true  # Timer fires once then stops
	flicker_timer.timeout.connect(_on_flicker_timer_timeout)
	
	# Start visible for 1 second
	show()
	flicker_timer.wait_time = 1
	flicker_timer.start()

func _on_flicker_timer_timeout():
	# Toggle visibility and set appropriate wait time
	if visible:
		# Was visible, now hide for 5 seconds
		hide()
		collision_shape.disabled = true
		flicker_timer.wait_time = 5.0
	else:
		# Was hidden, now show for 1 second
		show()
		collision_shape.disabled = false
		flicker_timer.wait_time = 1
	
	flicker_timer.start()
