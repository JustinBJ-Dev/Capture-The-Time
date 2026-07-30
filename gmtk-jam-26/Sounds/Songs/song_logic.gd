class_name SongObject extends AudioStreamPlayer

signal SongFinished(Name: String)
@export var play_next: SongObject
@export var SnR: SongObject
@export var Nor: SongObject

@export var SlowedReverb: bool = false

func  _ready():
	finished.connect(_done)

func _done() -> void:
	SongFinished.emit(self)
	pass
