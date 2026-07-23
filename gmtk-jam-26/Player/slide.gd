extends State

@export var Idle: State

@export_group("Slide")
@export var timer: float = 2.0
var counting_timer: float

@export var set_speed: float = 200000

func enter_state() -> void:
	counting_timer = timer
	parent.enable_horizantal_movement = true
	parent.standard_collider_enabled(false)
	parent.play_animation("Slide")
	
	counting_timer = timer

func update(delta: float) -> void:
	counting_timer -= delta
	
	
	if counting_timer <= 0 and parent.slideCast.is_colliding() == false:
		switch_state.emit(Idle)

func physics_update(delta: float) -> void:
	parent.speed = set_speed*parent.last_direction

func exit_state() -> void:
	parent.standard_collider_enabled(true)
	counting_timer = timer
