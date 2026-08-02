class_name Portal extends Area2D

signal  LevelFinished

@export var Enabled : bool = false
@export var anim : AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if Enabled == true:
		anim.play("open")
	else:
		anim.play("closed")
		pass
	pass


func _on_body_entered(_body):
	if Enabled == true:
		SFX.play_sound("Complete")
		LevelFinished.emit()
		queue_free()
	pass # Replace with function body.
