extends Node2D
var char_direction: Vector2 = Vector2.DOWN
var is_attacking: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	is_attacking=false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
