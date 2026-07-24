class_name Flag extends Area2D

signal collected

@export var sprite: AnimatedSprite2D
@export var collision : CollisionShape2D

var can_collect = true

# Called when the node enters the scene tree for the first time.
func _ready():
	sprite.play("default")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass



func _on_body_entered(body):
	sprite.play("collected")
	if can_collect == true:
		collected.emit()
		Audio.play_sound("Flag")
		can_collect = false
	pass # Replace with function body.
