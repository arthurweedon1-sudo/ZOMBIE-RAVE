extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var character_direction: Vector2
var can_attack: bool = true

func _physics_process(delta: float) -> void:
	character_direction.x=Input.get_axis("left","right")
	character_direction.y=Input.get_axis("up","down")
	character_direction=character_direction.normalized()
	
	if Input.is_action_just_pressed("right"):
		animated_sprite_2d.flip_h = true
		animated_sprite_2d.animation = "idle side"
	if Input.is_action_just_pressed("left"):
		animated_sprite_2d.flip_h = false
		animated_sprite_2d.animation = "idle side"
	if Input.is_action_just_pressed("down"):
		animated_sprite_2d.animation = "idle front"
	if Input.is_action_just_pressed("up"):
		animated_sprite_2d.animation = "idle back"
	
	if character_direction!=Vector2.ZERO:
		Global.char_direction=character_direction
	
	if Input.is_action_just_pressed("down") or Input.is_action_just_pressed("up") or Input.is_action_just_pressed("left") or Input.is_action_just_pressed("right"):
		attack()
		
func attack():
	if can_attack:
		can_attack=false
		Global.is_attacking=true
		await get_tree().create_timer(0.1).timeout
		Global.is_attacking=false
		can_attack=true
	
