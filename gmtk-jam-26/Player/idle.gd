extends State

@export var Run_State: State
@export var Jump_State: State

func enter_state() -> void:
	parent.speed = 0
	pass

func update(delta: float) -> void:
	if Input.is_action_pressed("Left") or Input.is_action_pressed("Right") and parent.is_on_floor():
		switch_state.emit(Run_State)
	
	
	if Input.is_action_just_pressed("Up"):
		switch_state.emit(Jump_State)
