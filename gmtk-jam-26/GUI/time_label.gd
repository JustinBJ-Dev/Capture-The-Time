class_name TimeGUI extends CanvasLayer

@export var timelabel : Label
@export var gradelabel : Label

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	grade_color()
	time_color()
	pass

func grade_color() -> void:
	if Score_Tracker.grade == "S":
		gradelabel.modulate = Color(0.0, 1.0, 1.0, 1.0)
	elif Score_Tracker.grade == "A" and Score_Tracker.can_get_S == false:
		gradelabel.modulate = Color(0.0, 0.0, 1.0, 1.0)
	elif Score_Tracker.grade == "A":
		gradelabel.modulate = Color(1.0, 1.0, 0.0, 1.0)
	elif Score_Tracker.grade == "B":
		gradelabel.modulate = Color(0.0, 1.0, 0.0, 1.0)
	elif Score_Tracker.grade == "C":
		gradelabel.modulate = Color(1.0, 1.0, 1.0, 1.0)
	elif Score_Tracker.grade == "D":
		gradelabel.modulate = Color(0.613, 0.284, 0.093, 1.0)
	elif Score_Tracker.grade == "F":
		gradelabel.modulate = Color(1.0, 0.0, 0.0, 1.0)
		
	pass

func time_color() -> void:
	if Score_Tracker.second_penalty == true:
		timelabel.modulate = Color(1.0, 0.0, 0.0)
	elif  Score_Tracker.first_penalty == true:
		timelabel.modulate = Color(1.0, 1.0, 0.0, 1.0)
	else:
		timelabel.modulate = Color(1.0, 1.0, 1.0)
	pass
