extends State

@export var idle: State
@export var Run_State: State


@export_group("Jump")
@export var gravity: int = 200
@export var jump_force: int = -300
@export var max_fall_speed: int = 600
@export var fall_multiplier: float = 2.0

@export_group("In Air")
@export  var air_speed: float
@export var air_resist: float

var timer = 0.5

func enter_state() -> void:
	timer = 0.5
	parent.velocity.y = jump_force

func physics_update(delta: float) -> void:
	parent.x_movement = Input.get_axis("Left", "Right")
	timer -= 0.1
	
	parent.speed = lerp(parent.speed, air_speed*parent.x_movement, air_resist)
	print(timer < -0.5)
	
	if Input.is_action_just_released("Up"):
		parent.velocity.y = 0
	
	if parent.is_on_floor() and timer <= 0:
		switch_state.emit(idle)
	
