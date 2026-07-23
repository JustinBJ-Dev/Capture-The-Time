class_name  Player extends CharacterBody2D

@export_group("Initial Properties")
@export var facing_right: bool = true

@export_group("Movement")

@export_subgroup("Jump")
@export var gravity: int = 200
@export var jump_force: int = -300
@export var max_fall_speed: int = 600
@export var fall_multiplier: float = 2.0
@export var coyote_time: float = 0.2
var coyote_time_counter: float
var coyote_jumper: bool

@export_subgroup("Running")
@export var speed: float

@export_subgroup("Sliding")
@export var slideCast: RayCast2D
var is_sliding: bool = false

@export_group("")
var x_movement
var enable_horizantal_movement: bool

func _ready():
	if facing_right == true:
		x_movement = 1
	else :
		x_movement = -1

func _physics_process(delta):
	if enable_horizantal_movement == true:
		hori_movement(delta)
	
	update_coyote_time(delta)
		
	 
	handle_gravity(delta)
	
	move_and_slide()

func update_coyote_time(delta: float) -> void:
	if is_on_floor():
		coyote_time_counter = coyote_time
	else:
		coyote_time_counter -= delta
	
	if coyote_time_counter <= 0:
		coyote_jumper = false
	else:
		coyote_jumper = true

func play_animation(name: StringName) -> void:
	get_node("AnimatedSprite2D").play(name)
	pass

func standard_collider_enabled(enabled: bool) -> void:
	if enabled == true:
		get_node("Standard").disabled = false
	if enabled == false:
		get_node("Standard").disabled = true

func sliding_collider_enabled(enabled: bool) -> void:
	if enabled == true:
		get_node("Sliding").disabled = false
	if enabled == false:
		get_node("Sliding").disabled = true

func hori_movement(delta: float):
	velocity.x = delta * speed
	pass

func handle_gravity(delta: float) -> void:
	if velocity.y > 0:
		velocity.y += gravity * fall_multiplier * delta
	else:
		velocity.y += gravity * delta
	
	if velocity.y > max_fall_speed:
		velocity.y = max_fall_speed
	pass
