class_name  Player extends CharacterBody2D

@export_group("Initial Properties")
@export var facing_right: bool = true
@export var sprite: AnimatedSprite2D
@export var respawn_point : Marker2D
@export var time_label : Label
var respawn_coordnates: Vector2

@export_group("Movement")

@export_subgroup("Jump")
@export var gravity: int = 200
@export var jump_force: int = -300
@export var max_fall_speed: int = 600
@export var fall_multiplier: float = 2.0
@export var coyote_time: float = 0.2
var coyote_time_counter: float
var coyote_jumper: bool

@export var ledgeCast: RayCast2D

@export_subgroup("Running")
@export var speed: float

@export_subgroup("Sliding")
@export var slideCast: RayCast2D
@export var slideCast_Right: RayCast2D
@export var slideArea: Area2D
var is_sliding: bool = false

@export_subgroup("Buffers")
@export var jump_buffer_time: float
var jump_buffer_counter: float
@export var slide_buffer_time: float
var slide_buffer_counter: float


@export_group("")
var x_movement
var last_direction
var enable_horizantal_movement: bool

func _ready():
	if facing_right == true:
		x_movement = 1
	else :
		x_movement = -1
	set_respawn()

func set_respawn() -> void:
	respawn_coordnates = respawn_point.global_position

func _process(_delta):
	time_label.text = str(Score_Tracker.current_level_time).pad_decimals(1)
	update_label()
	
	#if Input.is_action_just_pressed("Death"):
		#death(self)

func _physics_process(delta):
	
	if enable_horizantal_movement == true:
		hori_movement(delta)
	
	update_coyote_time(delta)
	update_jump_buffer(delta)
	update_slide_buffer(delta)
	update_direction() 
	update_flip()
	handle_gravity(delta)
	
	move_and_slide()

func update_label() -> void:
	if Score_Tracker.second_penalty == true:
		time_label.modulate = Color(1.0, 0.0, 0.0)
	elif  Score_Tracker.first_penalty == true:
		time_label.modulate = Color(1.0, 1.0, 0.0, 1.0)
	else:
		time_label.modulate = Color(1.0, 1.0, 1.0)

func update_direction() -> void:
	if x_movement == 0:
		return
	
	if last_direction != x_movement:
		last_direction = x_movement
	else:
		return
	pass

func update_flip() -> void:
	if last_direction == 1:
		sprite.flip_h = false
		ledgeCast.target_position.x = 20.0
		#("5")
	elif  last_direction == -1:
		sprite.flip_h = true
		ledgeCast.target_position.x = -20.0
	else:
		return
	pass

func update_coyote_time(delta: float) -> void:
	if is_on_floor():
		coyote_time_counter = coyote_time
	else:
		coyote_time_counter -= delta
	
	if coyote_time_counter <= 0:
		coyote_jumper = false
	else:
		coyote_jumper = true

func update_jump_buffer(delta: float) -> void:
	if Input.is_action_just_pressed("Jump"):
		jump_buffer_counter = jump_buffer_time
	#(jump_buffer_counter)
	if jump_buffer_counter > 0:
		jump_buffer_counter -= delta
	pass

func update_slide_buffer(delta: float) -> void:
	if Input.is_action_just_pressed("Slide"):
		slide_buffer_counter = slide_buffer_time
	
	if slide_buffer_counter > 0:
		slide_buffer_counter -= delta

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

func death(_body: Node2D ) -> void:
	self.global_position = respawn_coordnates
	Score_Tracker.awardScore -= 0.05
	Score_Tracker.CoinScore -= 0.02
	Score_Tracker.active_score()
	pass
