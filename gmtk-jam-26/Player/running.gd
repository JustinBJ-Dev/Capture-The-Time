extends State

@export var Jump: State
@export var Idle: State
@export var Slide: State
@export var Falling: State

@export_group("Running")
@export var set_speed: float = 2000
@export var acceleration: float

var starting_speed: int

func enter_state() -> void:
	starting_speed = parent.speed
	parent.enable_horizantal_movement = true
	parent.play_animation("Run")

func update(_delta: float) -> void:
	parent.x_movement = snapped(Input.get_axis("Left", "Right"), 1.0)
	
	if !Input.is_action_pressed("Left") and !Input.is_action_pressed("Right"):
		switch_state.emit(Idle)
	
	if Input.is_action_just_pressed("Slide"):
		switch_state.emit(Slide)

func physics_update(_delta: float) -> void:
	if Input.is_action_just_pressed("Jump") and parent.coyote_jumper == true:
		switch_state.emit(Jump)
	elif !parent.is_on_floor():
		switch_state.emit(Falling)
		
	parent.speed = lerp(parent.speed, set_speed*parent.x_movement, acceleration)
