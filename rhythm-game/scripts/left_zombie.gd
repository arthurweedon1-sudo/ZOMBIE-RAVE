extends Node2D

var is_hit=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	is_hit=false
	var tween=create_tween()
	await tween.tween_property(self, "global_position", Vector2(180, 90), 1)
	await tween.finished
	await get_tree().create_timer(0.05).timeout
	visible=false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func hit() -> void:
	if is_hit:
		return
	is_hit=true
	print("left hit")
