class_name TimeGUI extends CanvasLayer

@export var timelabel : Label

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Score_Tracker.second_penalty == true:
		timelabel.modulate = Color(1.0, 0.0, 0.0)
	elif  Score_Tracker.first_penalty == true:
		timelabel.modulate = Color(1.0, 1.0, 0.0, 1.0)
	else:
		timelabel.modulate = Color(1.0, 1.0, 1.0)
	pass
