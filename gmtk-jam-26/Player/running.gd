extends State

@export var Jump: State
@export var Idle: State

func update(delta: float) -> void:
	if Input.is_action_just_pressed("Up") and parent.is_on_floor():
		switch_state.emit(Jump)
	
	if !Input.is_action_pressed("Left") and !Input.is_action_pressed("Right"):
		switch_state.emit(Idle)

func _physics_process(delta):
	parent.speed = 10000
