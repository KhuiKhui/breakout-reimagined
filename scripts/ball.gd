extends CharacterBody2D

@onready var upgrade = $"../CanvasLayer/Upgrade"
@export var speed = 300
var screen_size
var player_size

var dir_x = 0
var dir_y = speed
var last_dir = 1

func _ready():
	screen_size = get_viewport_rect().size/2
	player_size = $CollisionShape2D.shape.get_rect().size
	#apply_effects()
	
func die():
	visible = false
	get_tree().paused = true
	$Timer.start()


func apply_effects():
	var effects = upgrade.effect
	for i in effects:
		if i == "fastball":
			speed += 400

	

func _physics_process(delta: float) -> void:
	if velocity.x == 0:
		dir_x = last_dir * speed
		last_dir = -last_dir
		velocity = Vector2(dir_x, dir_y)
		speed += 10
	if velocity.y == 0:
		dir_y = -dir_y
		velocity = Vector2(dir_x, dir_y)
		speed += 10
		
	move_and_slide()


func _on_timer_timeout() -> void:
	#var mouse_x = get_viewport().get_mouse_position().x
	#position.x = mouse_x
	#position.y = 0
	#velocity = Vector2(-dir_x, dir_y)
	#visible = true
	#speed = 300
	get_tree().paused = false
	get_tree().reload_current_scene()
