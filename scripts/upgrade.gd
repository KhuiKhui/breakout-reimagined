extends Node2D

@export var clone = preload("res://scenes/upgrades/clone.tscn")
@export var basicgun = preload("res://scenes/upgrades/basicgun.tscn")
@export var fastball = preload("res://scenes/upgrades/fastball.tscn")

@export var upgrades = [clone, basicgun, fastball]

@onready var platform = $"../../Platform"

@onready var ball = $"../../Ball"


func _ready():
	hide()
	
func _process(delta):
	pass

var effect = []

func _on_fastball_pressed() -> void:
	effect.append("fastball")
	get_tree().paused = false
	hide()
	ball.apply_effects()

func _on_basic_gun_pressed() -> void:
	effect.append("basicgun")
	get_tree().paused = false
	hide()
	platform.apply_effects()
	

func _on_clone_pressed() -> void:
	effect.append("clone")
	get_tree().paused = false
	hide()
	ball.apply_effects()
