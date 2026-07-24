class_name Sfx extends Node


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func play_sound(soundname : StringName) -> void:
	for i in get_children():
		if i is AudioStreamPlayer:
			if i.name == soundname:
				i.play()
		pass
	pass
