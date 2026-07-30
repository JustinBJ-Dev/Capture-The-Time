extends Control

var score: float

@export_group("Labels")
@export var TokensLabel: Label
@export var SecondsLabel: Label
@export var MusicMenu: OptionButton
@export var TauntLabel: Label
@export var TrackBLabel: Label
@export var PlayNext: Button

@export_group("Sounds")
@export var MUSIC: HSlider
@export var SFX_S: HSlider

@export_group("Grades")
@export_subgroup("S")
@export var S_Target_Score: float = 1
@export var S_texture: TextureRect
@export_subgroup("A")
@export var A_Target_Score: float = 90.9
@export var A_texture: TextureRect
@export_subgroup("B")
@export var B_Target_Score: float = 0.8
@export var B_texture: TextureRect
@export_subgroup("C")
@export var C_Target_Score: float = 0.7
@export var C_texture: TextureRect
@export_subgroup("D")
@export var D_Target_Score: float = 0.6
@export var D_texture: TextureRect
@export_subgroup("F")
@export var F_Target_Score: float = 0.5
@export var F_texture: TextureRect

func _ready():
	Score_Tracker.stop_tracking()
	scoring_logic()
	display_seconds_took()
	display_tokens_collected()
	
	display_music()
	audio_sliders()
	pass # Replace with function body.

func display_tokens_collected() -> void:
	TokensLabel.text = str(Score_Tracker.coinsCollects).pad_decimals(0) + "/" + str(Score_Tracker.totalCoins).pad_decimals(0)
	pass

func display_seconds_took() -> void:
	SecondsLabel.text = str(Score_Tracker.time_took).pad_decimals(2)
	pass

func scoring_logic() -> void:
	score = Score_Tracker.CoinScore - Score_Tracker.time_penalty + Score_Tracker.awardScore
	
	if score >= S_Target_Score && (Score_Tracker.coinsCollects == Score_Tracker.totalCoins) && (Score_Tracker.time_penalty == 0 or (score >= 1.8)):
		S_texture.visible = true
		Score_Tracker.got_s_rank = true
		if Score_Tracker.first_b_rank == false:
			Score_Tracker.first_b_rank = true
			Song_Manager.Normal_Song.play_next = Song_Manager.Hard
			TrackBLabel.visible = true
			PlayNext.visible = true
		taunt("S")
	elif score >= A_Target_Score && ((Score_Tracker.coinsCollects / Score_Tracker.totalCoins) > 0.7):
		A_texture.visible = true
		taunt("A")
		if Score_Tracker.first_b_rank == false:
			Score_Tracker.first_b_rank = true
			Song_Manager.Normal_Song.play_next = Song_Manager.Hard
			Score_Tracker.got_b_rank = true
			TrackBLabel.visible = true
			PlayNext.visible = true
	elif score >= B_Target_Score:
		B_texture.visible = true
		taunt("B")
	elif score >= C_Target_Score:
		C_texture.visible = true
		taunt("C")
	elif score > D_Target_Score:
		D_texture.visible = true
		taunt("D")
	else:
		F_texture.visible = true
		taunt("F")

func display_music():
	if Score_Tracker.got_s_rank == true:
		MusicMenu.visible = true
	else: 
		MusicMenu.visible = false

func select_music(option : int) -> void:
	if option == 1:
		Song_Manager.slowed_and_reverb()
	elif option == 2:
		Song_Manager.slowed_and_reverb()
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("Jump"):
		Score_Tracker.start_game()
	if Score_Tracker.got_b_rank == true:
		TrackBLabel.visible = true
		PlayNext.visible = true
		
	pass

func _on_button_pressed():
	Score_Tracker.start_game()
	pass # Replace with function body.

func audio_sliders():
	SFX_S.value = db_to_linear(db_to_linear(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("SFX"))))
	MUSIC.value = db_to_linear(db_to_linear(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Songs"))))
	
	MUSIC.value_changed.connect(Song_Manager.song_volume_value, MUSIC.value)
	SFX_S.value_changed.connect(SFX.sfx_volume_value, SFX_S.value)
	pass

func _on_sfx_drag_ended(value_changed):
	SFX.play_sound("Jump")
	pass # Replace with function body.


func taunt(grade : StringName) -> void:
	if grade == "F":
		TauntLabel.text = "I know you can do better than this."
	elif grade == "D":
		if score > D_Target_Score:
			TauntLabel.text = "Is that best you got."
		elif (Score_Tracker.coinsCollects / Score_Tracker.totalCoins) > 0.25:
			TauntLabel.text = "Maybe try playing a bit faster."
		elif (Score_Tracker.time_penalty < 0.25):
			TauntLabel.text = "Maybe collect some of them clocks."
	elif  grade == "C":
		if Score_Tracker.CoinScore < 0.5:
			TauntLabel.text = "So you may want more clocks"
		else:
			TauntLabel.text = "How does it feel to be just average,\n don't you wanna be better."
	elif grade == "B":
		TauntLabel.text = "This is good,\n BUT could you do better."
	elif grade == "A":
		if Score_Tracker.time_penalty > 0 && score >= S_Target_Score:
			TauntLabel.text = "Your almost perfect.\n But you may want to play a little faster"
		else:
			TauntLabel.text = "Your almost perfect,\n but I think you could do better"
	elif grade == "S":
		TauntLabel.text = "Congrats. You've reached the top"
		pass
	pass


func _on_restart_timer_pressed():
	Song_Manager.play(Song_Manager.current_song.play_next)
	pass # Replace with function body.
