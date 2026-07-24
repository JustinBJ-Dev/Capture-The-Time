extends Control

@export var First_Level: String
var click: bool = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("Jump"):
		Score_Tracker.start_game()
	pass


func _on_button_pressed():
	click = true
	Score_Tracker.start_game()
	pass # Replace with function body.
