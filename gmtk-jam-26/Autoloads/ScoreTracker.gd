extends Node

var DEBUG_grade: String

var got_s_rank: bool = false
var can_get_S: bool = true

var first_b_rank: bool = false
var got_b_rank: bool = false

var totalCoins: float = 0
var coinsCollects: float = 0
var CoinScore: float

var awardScore: float = 0.1

var time_took: float
var time_penalty: float = 0.0

var direct_affect_score: float = 0

var current_level_time: float
var first_penalty: bool
var second_penalty: bool

var score: float = 0.7
var grade: String = "5"

func _ready():
	set_process(false)

func _process(delta):
	time_took += delta
	

func reset() -> void:
	totalCoins = 0
	coinsCollects = 0
	time_took = 0
	time_penalty = 0
	awardScore = 0
	CoinScore = 0
	score = 0.5
	can_get_S = true
	grade = "F"

func start_tracking():
	set_process(true)

func stop_tracking():
	CoinScore = coinsCollects / totalCoins
	if coinsCollects == totalCoins:
		CoinScore += 0.02
	set_process(false)

func penalize(amount : float) -> void:
	time_penalty += amount
	time_penalty = clampf(time_penalty, -1, 0.3)
	if time_penalty > 0:
		can_get_S = false
	pass

func reward(amount : float) -> void:
	awardScore += amount
	awardScore = clampf(awardScore, 0, 0.35)

func afffect_direct_score(amount : float) -> void:
	score += amount
	active_score()

func start_game():
	Scene_Loader.load_scene(Scene_Loader.First_Level)
	reset()
	start_tracking()
	if Song_Manager.current_song == null:
		Song_Manager.play(Song_Manager.Normal_Song)
	
	


func active_score() -> void:
	if grade != "F":
		score = (CoinScore - time_penalty + awardScore)
	else:
		score = score
		time_penalty = clampf(time_penalty, 0, 0.2)
	
	
	grade_score()
	
	score = clamp(score, 0.0, 1.0)
	
	
	#print(grade)
	pass

func grade_score() -> void:
	if score > 0.999 && coinsCollects / totalCoins == 1 && time_penalty == 0.0:
		grade = "S"
	elif score >= 0.98:
		grade = "A"
	elif score >= 0.7:
		grade = "B"
	elif score >= 0.5:
		grade = "C"
		
	elif score >= 0.3:
		grade = "D"
	elif  score < 0.1:
		grade = "F"
