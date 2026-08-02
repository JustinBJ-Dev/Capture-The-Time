extends State

@export var Run_State: State
@export var Jump_State: State
@export var Slide: State
@export var Falling: State

@export var decceleration: float

func enter_state() -> void:
	parent.play_animation("NewIdle")
	
	pass

func update(_delta: float) -> void:
	if Input.is_action_pressed("Left") or Input.is_action_pressed("Right") and parent.is_on_floor():
		switch_state.emit(Run_State)
	
func physics_update(_delta: float) -> void:
	if parent.speed != 0:
		parent.speed = lerp(parent.speed, 0.0, decceleration)
	
	if Input.is_action_just_pressed("Jump") or parent.jump_buffer_counter > 0:
		if parent.coyote_jumper == true:
			switch_state.emit(Jump_State)
	if parent.is_on_floor() != true:
		switch_state.emit(Falling)
		
	if Input.is_action_just_pressed("Slide") or  parent.slide_buffer_counter > 0 or parent.slideArea.has_overlapping_bodies() == true:
		if parent.is_on_floor():
			switch_state.emit(Slide)
