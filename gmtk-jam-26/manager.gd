class_name  Manager extends Node2D

@export var LevelTimer: Timer
@export var TimerLabel: Label
@export var Coin_Manager: CoinManager
# Called when the node enters the scene tree for the first time.

func _ready():
	for i in get_children():
		if i is Coin:
			i.Coin_Collected.connect(Coin_Manager.coins_collected)
			print(i)
		pass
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
