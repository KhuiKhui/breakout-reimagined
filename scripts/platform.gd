extends StaticBody2D

@export var speed = 400
var screen_size
var player_size
@onready var upgrade = $"../CanvasLayer/Upgrade"
var gun

func _ready():
	screen_size = get_viewport_rect().size
	player_size = $Hitbox/CollisionShape2D.shape.get_rect().size	

func apply_effects():
	var effects = upgrade.effect
	for i in effects:
		if i == "basicgun":
			gun = preload("res://scenes/gun.tscn").instantiate()
			gun.position = Vector2(0, -player_size.y/2)
			add_child(gun)			

@export var side_menu : Node

func _process(delta):
	
	var mouse_x = get_viewport().get_mouse_position().x
	
	var min_x = player_size.x / 2
	var max_x = screen_size.x - player_size.x / 2
	
	position.x = clamp(mouse_x - screen_size.x/2, (-screen_size.x+player_size.x)/2 + 330, (screen_size.x-player_size.x)/2 - 330)

	
	


func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.name != self.name:
		print(body.name, " collided with Platform's hitbox")
