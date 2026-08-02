extends State

@export var Idle: State
@export var Jump: State

@export_group("Slide")
@export var timer: float = 2.0
var counting_timer: float

@export var set_speed: float = 200000
var true_speed: float
var flip: bool = false

func enter_state() -> void:
	counting_timer = timer
	parent.enable_horizantal_movement = true
	parent.slideCast.enabled = true
	parent.slideCast_Right.enabled = true
	parent.standard_collider_enabled(false)
	parent.play_animation("NewSlide")
	
	SFX.play_sound("Slide")
	
	true_speed = set_speed
	flip = false
	
	counting_timer = timer

func update(delta: float) -> void:
	counting_timer -= delta
	
	

func physics_update(_delta: float) -> void:
	
	parent.speed = true_speed*parent.last_direction
	flip_dir()
	
	if (counting_timer <= 0 and parent.slideCast.is_colliding() == false and parent.slideCast_Right.is_colliding() == false and parent.jump_buffer_counter > 0 and parent.coyote_time_counter > 0):
		switch_state.emit(Jump)
	elif (parent.is_on_floor() == false && parent.jump_buffer_counter > 0 and parent.coyote_time_counter > 0):
		switch_state.emit(Jump)
	elif counting_timer <= 0 and parent.slideCast.is_colliding() == false and parent.slideCast_Right.is_colliding() == false && parent.slide_buffer_counter > 0 && parent.is_on_floor() == true:
		switch_state.emit(self)
	elif counting_timer <= 0 and parent.slideCast.is_colliding() == false and parent.slideCast_Right.is_colliding() == false:
		if parent.slideArea.has_overlapping_bodies() == false:
			switch_state.emit(Idle)
		else:
			print("fixed")

func flip_dir() -> void:
	if (parent.ledgeCast.is_colliding() == true && flip == false) && (parent.slideCast.is_colliding() == true and parent.slideCast_Right.is_colliding() == true):
		true_speed *= -1
		flip = true
	elif parent.ledgeCast.is_colliding() == true && flip == false && parent.is_on_wall():
		true_speed *= -1
		flip = true
	elif parent.ledgeCast.is_colliding() == true && flip == false && (parent.slideCast.is_colliding() == true or parent.slideCast_Right.is_colliding() == true) :
		parent.slide_buffer_counter = 0
		switch_state.emit(Idle)
	pass


func exit_state() -> void:
	parent.standard_collider_enabled(true)
	parent.slideCast.enabled = false
	parent.slideCast_Right.enabled = false
	counting_timer = timer
