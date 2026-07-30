extends Node

@export var Normal_Song: SongObject
@export var Slowed_And_Reverb: SongObject

@export var Hard: SongObject
@export var HardSlowed_And_Reverb: SongObject

var current_song: SongObject

func play(song: SongObject):
	if current_song != song:
		for i in get_children():
			if i is SongObject:
				if i == current_song:
					i.stop()
	if song.playing != true:
		song.play()
		current_song = song

func slowed_and_reverb():
	if current_song.SlowedReverb == false:
		play(current_song.SnR)
	elif current_song.SlowedReverb == true:
		play(current_song.Nor)
	else:
		return

func stop(song : SongObject):
	if song.playing == false:
		song.stop()
		

func song_finishes(song: SongObject) -> void:
	if current_song == song:
		await get_tree().create_timer(3).timeout
		if song.play_next == null:
			play(song)
		else:
			play(song.play_next)
	else:
		return

func song_volume_value(value: float):
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Songs"), linear_to_db(value))
	pass

func backup_song() -> void:
	if current_song == null:
		play(Hard)
