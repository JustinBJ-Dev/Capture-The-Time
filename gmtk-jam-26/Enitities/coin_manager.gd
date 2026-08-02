class_name CoinManager extends Node

@export var LevelManager : Manager



func coins_collected() -> void:
	Score_Tracker.coinsCollects += 1
	LevelManager.add_time(3.0)
	pass
