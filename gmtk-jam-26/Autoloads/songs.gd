extends Node

@export var Normal_Song: AudioStreamPlayer
@export var Slowed_And_Reverb: AudioStreamPlayer

var current_song: AudioStreamPlayer

func play(song: AudioStreamPlayer):
	print(song)
	if current_song != song:
		for i in get_children():
			if i is AudioStreamPlayer:
				if i == current_song:
					i.stop()
	print(song)
	if song.playing != true:
		song.play()
		current_song = song

func stop(song : AudioStreamPlayer):
	if song.playing == false:
		song.stop()
		

func song_finishes(song: AudioStreamPlayer) -> void:
	if current_song == song:
		await get_tree().create_timer(5).timeout
		play(song)
		
	else:
		return
