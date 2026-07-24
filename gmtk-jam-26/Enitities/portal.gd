class_name Portal extends Area2D

signal  LevelFinished

@export var Enabled : bool = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_body_entered(body):
	if Enabled == true:
		Audio.play_sound("Complete")
		LevelFinished.emit()
		queue_free()
	pass # Replace with function body.
