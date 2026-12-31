extends Node2D
@onready var fail_area: Area2D = $"fail area"
@onready var hit_area: Area2D = $"hit area"


var facing = "down"


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("down"):
		facing="down"
		
	if event.is_action_pressed("up"):
		facing="up"
		
	if event.is_action_pressed("left"):
		facing="left"
		
	if event.is_action_pressed("right"):
		facing="right"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for i in hit_area.get_overlapping_areas():
		if Global.is_attacking:
			if (facing=="down" and i.name=="up") or (facing=="up" and i.name=="down") or (facing=="left" and i.name=="right") or (facing=="right" and i.name=="left"):
				i.get_parent().hit()
