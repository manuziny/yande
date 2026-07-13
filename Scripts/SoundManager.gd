extends Node

var player: AudioStreamPlayer

var click_sound: AudioStream
var correct_sound: AudioStream
var wrong_sound: AudioStream


func _ready() -> void:
	player = AudioStreamPlayer.new()
	add_child(player)

	click_sound = load("res://Audio/SFX/Clique.ogg")
	correct_sound = load("res://Audio/SFX/Acerto.ogg")
	wrong_sound = load("res://Audio/SFX/Erro.ogg")


func tocar_clique() -> void:
	tocar_som(click_sound)


func tocar_acerto() -> void:
	tocar_som(correct_sound)


func tocar_erro() -> void:
	tocar_som(wrong_sound)


func tocar_som(som: AudioStream) -> void:
	if som == null:
		return

	player.stream = som
	player.play()
