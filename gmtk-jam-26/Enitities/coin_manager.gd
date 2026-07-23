class_name CoinManager extends Node

@export var LevelManager : Manager

func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func coins_collected() -> void:
	Score_Tracker.coinsCollects += 1
	LevelManager.add_time(3.0)
	pass
