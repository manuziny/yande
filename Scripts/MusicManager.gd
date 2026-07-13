extends Node

var player: AudioStreamPlayer
var musica_atual: String = ""


func _ready() -> void:
	player = AudioStreamPlayer.new()
	add_child(player)

	player.bus = "Master"


func tocar_musica(caminho: String) -> void:
	if caminho.is_empty():
		return

	if musica_atual == caminho and player.playing:
		return

	var musica = load(caminho)

	if musica == null:
		push_error("Não foi possível carregar a música: " + caminho)
		return

	musica_atual = caminho
	player.stream = musica
	player.play()


func parar_musica() -> void:
	player.stop()
	player.stream = null
	musica_atual = ""


func alterar_volume(volume_db: float) -> void:
	player.volume_db = volume_db
