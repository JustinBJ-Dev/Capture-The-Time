extends State

@export var idle: State
@export var Run_State: State
@export var slide: State
@export var jump: State

@export_group("Jump")
@export var gravity: int = 200
@export var jump_force: int = -300
@export var max_fall_speed: int = 600
@export var fall_multiplier: float = 2.0

@export_group("In Air")
@export  var air_speed: float
@export var air_resist: float
@export var short_hop_time: float = 0
var short_hop_counter: float = 0
var short_hop: bool = false

@export_group("Ledge hop")
@export var ledge_hop_threshold = 100
@export var ledge_hop_speed = 100


var timer = 0.5
var falling: bool = false


func enter_state() -> void:
	parent.enable_horizantal_movement = true
	parent.velocity.y = 0

func physics_update(delta: float) -> void:
	parent.x_movement = snapped(Input.get_axis("Left", "Right"), 1.0)
	
	parent.velocity.y *= 1.025
	timer -= 0.1
	
	parent.speed = lerp(parent.speed, air_speed*parent.x_movement, air_resist)
	#(timer < -0.5)
	
	parent.play_animation("Down")
	
	if Input.is_action_just_pressed("Jump") && parent.coyote_jumper == true:
		switch_state.emit(jump)
	
	if parent.is_on_floor() and timer <= 0 and parent.slide_buffer_counter > 0:
		switch_state.emit(slide)
	elif parent.is_on_floor() and timer <= 0:
		switch_state.emit(idle)
	
	print(parent.velocity.y)
	

func  exit_state() -> void:
	falling = false
