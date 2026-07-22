extends CharacterBody2D

@export_group("Movement")

@export_subgroup("Jump")
@export var gravity: int = 200
@export var jump_force: int = -300
@export var max_fall_speed: int = 600
@export var fall_multiplier: float = 2.0

@export_subgroup("Running")
@export var speed: int = 2000
@export var acceleration: int
@export var decceleration: int

@export_group("")

func _physics_process(delta):
	
	
	handle_gravity(delta)
	handle_running(delta)
	handle_jump(delta)
	
	move_and_slide()

func handle_gravity(delta: float) -> void:
	if velocity.y > 0:
		velocity.y += gravity * fall_multiplier * delta
	else:
		velocity.y += gravity * delta
	
	if velocity.y > max_fall_speed:
		velocity.y = max_fall_speed
	pass

func handle_running(delta: float) -> void:
	var x_movement = Input.get_axis("Left", "Right")
	
	velocity.x = x_movement * delta * speed
	pass

func handle_jump(delta: float) -> void:
	if is_on_floor() and Input.is_action_just_pressed("Up"):
		velocity.y = jump_force
	pass
