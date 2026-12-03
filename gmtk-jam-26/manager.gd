class_name  Manager extends Node2D

@export var NextScene: StringName = &"FILL ME"
@export var straightToEnd : bool = false
@export var testing : bool
@export var firstLevel : bool = false

@export_group("Double Level")
@export var DoubleLevel: bool = false
@export var DoubleMarker: Marker2D
@export var camera : Camera2D
@export var player : Player

@export_group("Node")
@export var LevelTimer: Timer
@export var TimerLabel: TimeGUI
@export var Coin_Manager: CoinManager
@export var LevelPortal: Portal
var flag_count : int = 0
var room_coins : int = 0

@export_group("Penalty Timer")
var penTimer: float = 0
@export var pen_1: float = 5
@export var pen_1_amt: float = 0.04
var has_been_pen_1: bool = false
var pen1_played: bool = false
@export var pen_2: float = 10
@export var pen_2_amt: float = 0.1
var has_been_pen_2: bool = false
var pen2_played: bool = false

@export_subgroup("Reward")
@export var award_amt: float = 0.05



func change_camera() -> void:
	if DoubleLevel == true:
		if DoubleMarker.global_position.x - player.global_position.x < 0:
			move_camera_smoothly(480)
			#camera.offset.x = 480
		elif DoubleMarker.global_position.x - player.global_position.x > 0:
			move_camera_smoothly(0)
			#camera.offset.x = 0
	pass


func move_camera_smoothly(pos : float):
	if abs(camera.offset.x - pos) > 0.1:
		camera.offset.x = lerp(camera.offset.x, pos, 0.1)
	else:
		print(pos)
	pass

func _ready():
	Song_Manager.backup_song()
	
	for i in get_children():
		if i is Coin:
			i.Coin_Collected.connect(Coin_Manager.coins_collected)
			Score_Tracker.totalCoins += 1
		elif i is Flag:
			flag_count += 1
			i.collected.connect(_on_flag_collected)
		elif i is Portal:
			i.LevelFinished.connect(_change_scene)
	
	start_counting()
	
	if firstLevel == true:
		TimerLabel.gradelabel.visible = false
	else:
		TimerLabel.gradelabel.visible = true
	
	LevelTimer.timeout.connect(_time_penalty)
	LevelTimer.timeout.connect(_change_scene)
	pass # Replace with function body.

func start_counting() -> void:
	#("ITS A COMIN")
	Score_Tracker.start_tracking()
	Score_Tracker.active_score()
	Score_Tracker.first_penalty = false
	Score_Tracker.second_penalty = false

func _process(delta):
	if Input.is_action_just_pressed("Restart"):
		Score_Tracker.start_game()
	
	TimerLabel.timelabel.text = str(LevelTimer.time_left).pad_decimals(1) 
	TimerLabel.gradelabel.text = Score_Tracker.grade
	penTimer += delta
	
	Score_Tracker.current_level_time = LevelTimer.wait_time
	
	
	if penTimer > pen_1 && Score_Tracker.second_penalty == false:
		Score_Tracker.first_penalty = true
		if pen1_played == false:
			SFX.play_sound("Penalty")
			pen1_played = true
			
		
	if  penTimer > pen_2 && Score_Tracker.first_penalty == true:
		Score_Tracker.second_penalty = true
		if pen2_played == false:
			SFX.play_sound("Penalty")
			pen2_played = true
			
	
	penalties()
	change_camera()
	pass

func add_time(time : float) -> void:
	var currentTime = LevelTimer.time_left
	LevelTimer.stop()
	LevelTimer.wait_time = currentTime + time
	LevelTimer.start()
	pass

func penalties() -> void:
	if penTimer > pen_1 && has_been_pen_1 == false:
		Score_Tracker.penalize(pen_1_amt)
		Score_Tracker.awardScore -= 0.05
		has_been_pen_1 = true
		Score_Tracker.can_get_S = false
		Score_Tracker.active_score()
		return
	if  penTimer > pen_2 && has_been_pen_2 == false:
		Score_Tracker.penalize(pen_2_amt)
		Score_Tracker.awardScore -= 0.05
		has_been_pen_2 = true
		Score_Tracker.can_get_S = false
		Score_Tracker.active_score()
		return
	pass

func awards() -> void:
	if penTimer < pen_1:
		Score_Tracker.reward(award_amt)
		if Score_Tracker.grade == "F":
			Score_Tracker.afffect_direct_score(0.4)

func _time_penalty() -> void:
	Score_Tracker.afffect_direct_score(-0.2)

func _on_flag_collected():
	flag_count -= 1
	penalties()
	if flag_count == 0:
		LevelPortal.Enabled = true
		SFX.play_sound("Door")

func _all_coins_collected() -> void:
	if Score_Tracker.coinsCollects / Score_Tracker.totalCoins != 1:
		Score_Tracker.can_get_S = false

func _change_scene() -> void:
	_all_coins_collected()
	awards()
	Score_Tracker.stop_tracking()
	if testing == true:
		LevelTimer.paused = true
		return
	if straightToEnd == true:
		NextScene = "uid://b1mac1avpaf4"
		
	if NextScene != "FILL ME":
		Scene_Loader.load_scene(NextScene)
	else:
		NextScene = "uid://b1mac1avpaf4"
		Scene_Loader.load_scene(NextScene)
		pass
