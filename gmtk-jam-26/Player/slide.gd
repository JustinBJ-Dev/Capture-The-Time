extends State

@export var Idle: State

@export_group("Slide")
@export var timer: float = 2.0
var counting_timer: float

@export var set_speed: float = 200000
var true_speed: float
var flip: bool = false

func enter_state() -> void:
	counting_timer = timer
	parent.enable_horizantal_movement = true
	parent.standard_collider_enabled(false)
	parent.play_animation("NewSlide")
	
	Audio.play_sound("Slide")
	
	true_speed = set_speed
	flip = false
	
	counting_timer = timer

func update(delta: float) -> void:
	counting_timer -= delta
	
	
	if counting_timer <= 0 and parent.slideCast.is_colliding() == false and parent.slideCast_Right.is_colliding() == false:
		switch_state.emit(Idle)

func physics_update(delta: float) -> void:
	flip_dir()
	parent.speed = true_speed*parent.last_direction

func flip_dir() -> void:
	if parent.ledgeCast.is_colliding() == true && flip == false && parent.slideCast.is_colliding() == true && parent.slideCast_Right.is_colliding() == true:
		print(true_speed)
		true_speed *= -1
		flip = true
		print(true_speed)
	pass


func exit_state() -> void:
	parent.standard_collider_enabled(true)
	counting_timer = timer
