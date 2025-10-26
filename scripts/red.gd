extends Block
@onready var ball = $Ball
func on_hit():
	block_score.emit(100)
	block_hit.emit()
	queue_free()
