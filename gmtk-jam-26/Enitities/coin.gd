class_name Coin extends Area2D

signal Coin_Collected
@export var anim : AnimatedSprite2D
# Called when the node enters the scene tree for the first time.
func _ready():
	anim.play("default")
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_body_entered(body):
	emit_signal("Coin_Collected")
	Audio.play_sound("Coin")
	queue_free()
	pass # Replace with function body.
