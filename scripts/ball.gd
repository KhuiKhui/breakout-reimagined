extends CharacterBody2D

@onready var upgrade = $"../CanvasLayer/Upgrade"
@export var speed = 500
var screen_size
var player_size
var initial_pos

var audio = AudioStreamPlayer2D.new()


func _ready():
	screen_size = get_viewport_rect().size/2
	player_size = $Hitbox/CollisionShape2D.shape.get_rect().size
	initial_pos = position
	add_child(audio)
	
func die():
	visible = false
	$Timer.start()


func apply_effects():
	var effects = upgrade.effect
	for i in effects:
		if i == "fastball":
			speed += 400

	

var direction = Vector2(1, 1).normalized()
func _physics_process(delta):

	velocity = direction * speed
	var collision = move_and_collide(velocity * delta)
	
	if collision:
		direction = direction.bounce(collision.get_normal())
		
	


func _on_timer_timeout() -> void:
	position = initial_pos
	visible = true
	speed = 500
	#get_tree().reload_current_scene()
	
	
func handle_sfx(body: Node2D):
	if body == platform:
		audio.stream = load("res://assets/ball_touch_platform.wav")
	else:
		audio.stream = load("res://assets/ball_touch_box.wav")
		
	audio.volume_db = -10.0
	audio.play()

@export var platform: Node
func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.name != self.name:
		print(body.name, " collided with Ball's hitbox")
		handle_sfx(body)
		$CPUParticles2D.emitting = true
		
		
		
