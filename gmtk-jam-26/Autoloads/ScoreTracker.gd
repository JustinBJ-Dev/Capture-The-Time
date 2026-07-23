extends Node

var totalCoins: float = 0
var coinsCollects: float = 0
var CoinScore: float

var time_took: float
var time_penalty: float = 0

func _ready():
	set_process(false)

func _process(delta):
	time_took += delta

func start_tracking():
	set_process(true)

func stop_tracking():
	CoinScore = coinsCollects / totalCoins
	set_process(false)

func penalize(amount : float) -> void:
	time_penalty += amount
	print(amount)
	pass
