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
@export var short_hop_time: float = 0
var short_hop_counter: float = 0
var short_hop: bool = false

@export_group("Ledge hop")
@export var ledge_hop_threshold = 100
@export var ledge_hop_speed = 100


var timer = 0.5


func enter_state() -> void:
	parent.enable_horizantal_movement = true
	short_hop_counter = 0
	short_hop = false
	timer = 0.5
	parent.velocity.y = jump_force
	
	Audio.play_sound("Jump")

func physics_update(delta: float) -> void:
	parent.x_movement = snapped(Input.get_axis("Left", "Right"), 1.0)
	timer -= 0.1
	
	parent.speed = lerp(parent.speed, air_speed*parent.x_movement, air_resist)
	#print(timer < -0.5)
	if parent.velocity.y <= 0:
		parent.play_animation("Up")
	else:
		parent.play_animation("Down")
	#print(short_hop_counter)
	
	handle_short_hop(delta)
	#handle_ledge_hopping()
	
	if parent.is_on_floor() and timer <= 0:
		switch_state.emit(idle)


func handle_short_hop(delta: float) -> void:
	if parent.velocity.y <= 0:
		short_hop_counter += delta
	
	
	if !Input.is_action_pressed("Jump") and short_hop_counter > short_hop_time and short_hop == false:
		parent.velocity.y = 0
		short_hop = true

func handle_ledge_hopping():
	if parent.velocity.y >= 0:
		return
	if !parent.ledgeCast.is_colliding():
		return
	if parent.is_on_wall():
		return
	
	var collision_point = parent.ledgeCast.get_collision_point()
	var vertical_offset = collision_point.y - parent.global_position.y
	
	if vertical_offset < ledge_hop_threshold:
		print("hop", timer)
		parent.velocity.y = -ledge_hop_speed
	pass
