extends Node

var got_s_rank: bool = false

var totalCoins: float = 0
var coinsCollects: float = 0
var CoinScore: float

var awardScore: float = 0.1

var time_took: float
var time_penalty: float = 0

var current_level_time: float
var first_penalty: bool
var second_penalty: bool

func _ready():
	set_process(false)

func _process(delta):
	time_took += delta

func reset() -> void:
	totalCoins = 0
	coinsCollects = 0
	time_took = 0
	time_penalty = 0
	CoinScore = 0

func start_tracking():
	set_process(true)

func stop_tracking():
	CoinScore = coinsCollects / totalCoins
	if coinsCollects == totalCoins:
		CoinScore += 0.02
	set_process(false)

func penalize(amount : float) -> void:
	time_penalty += amount
	pass

func reward(amount : float) -> void:
	awardScore += amount

func start_game():
	Scene_Loader.load_scene(Scene_Loader.First_Level)
	start_tracking()
	reset()
	if Song_Manager.current_song == null:
		Song_Manager.play(Song_Manager.Normal_Song)
