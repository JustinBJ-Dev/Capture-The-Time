extends AudioStreamPlayer

signal SongFinished(Name: String)
# Called when the node enters the scene tree for the first time.
func  _ready():
	finished.connect(_done)

func _done() -> void:
	SongFinished.emit(self)
	pass
