class_name  Manager extends Node2D

@export var LevelTimer: Timer
@export var TimerLabel: Label
@export var Coin_Manager: CoinManager
@export var LevelPortal: Portal
var flag_count : int = 0
# Called when the node enters the scene tree for the first time.

func _ready():
	for i in get_children():
		if i is Coin:
			i.Coin_Collected.connect(Coin_Manager.coins_collected)
			print(i)
		elif i is Flag:
			flag_count += 1
			i.collected.connect(_on_flag_collected)
	pass # Replace with function body.


func _process(delta):
	TimerLabel.text = str(LevelTimer.time_left).pad_decimals(2)
	pass

func add_time(time : float) -> void:
	var currentTime = LevelTimer.time_left
	LevelTimer.stop()
	LevelTimer.wait_time = currentTime + time
	LevelTimer.start()
	pass


func _on_flag_collected():
	flag_count -= 1
	
	if flag_count == 0:
		LevelPortal.Enabled = true
