extends Sprite2D



@export var speed: float = 5
@export var CW: bool = true
@export var still: bool = false

var angular_speed = PI

func _ready():
	if CW == false:
		angular_speed *= -1
	

func _process(delta):
	if still == false:
		rotation += angular_speed * delta / speed
