extends Node2D

@export var boss = preload("res://scenes/block_types/boss.tscn")
@export var blue = preload("res://scenes/block_types/blue.tscn")
@export var red = preload("res://scenes/block_types/red.tscn")
@export var white = preload("res://scenes/block_types/white.tscn")
@export var blocks = [blue, red, white, boss]
@export var move_speed: float = 20
@export var blocks_per_row: int = 10
@export var block_spacing: float = 64.0
@export var row_spacing: float = 64.0
@export var spawn_interval: float = 2.0

var time_since_last_spawn: float = 0.0
var current_row_offset: float = 0.0

func _ready():
	spawn_row()

func _process(delta):
	position.y += move_speed * delta
	
	time_since_last_spawn += delta
	
	if time_since_last_spawn >= spawn_interval:
		spawn_row()
		time_since_last_spawn = 0.0

func spawn_row():
	var total_width = (blocks_per_row - 1) * block_spacing
	var start_x = -total_width / 2.0
	
	for i in range(blocks_per_row):
		var chosen = blocks[randi() % blocks.size()]
		var block = chosen.instantiate()
		block.name = "Block"
		var x_pos = start_x + (i * block_spacing)
		
		block.position = Vector2(x_pos, -current_row_offset)
		
		block.block_hit.connect(block_in_wave_hit)
		block.block_score.connect(block_in_wave_score)
		
		add_child(block)
	
	# Move next row down
	current_row_offset += row_spacing
	
	
signal wave_block_hit
signal wave_block_effect(new_scale)
signal wave_block_score(score)

func block_in_wave_hit():
	wave_block_hit.emit()
	
func block_in_wave_score(score):
	wave_block_score.emit(score)
	
