extends Control

@export var First_Level: String
var click: bool = false

@export var MUSIC: HSlider
@export var SFX_S: HSlider
# Called when the node enters the scene tree for the first time.
func _ready():
	audio_sliders()
	Song_Manager.play(Song_Manager.Normal_Song)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if Input.is_action_just_pressed("Jump"):
		Score_Tracker.start_game()
	pass


func _on_button_pressed():
	click = true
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
