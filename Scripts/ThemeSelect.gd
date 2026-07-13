extends Control

func _ready() -> void:
	MusicManager.tocar_musica(
		"res://Audio/menu.ogg"
	)
	
func _on_voltar_button_pressed() -> void:
	SoundManager.tocar_clique()
	get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")

func _on_epidemias_pressed() -> void:
	SoundManager.tocar_clique()
	GameManager.tema_atual = "epidemias"
	get_tree().change_scene_to_file("res://Scenes/ThemeIntro.tscn")
	
func _on_missionarios_pressed() -> void:
	SoundManager.tocar_clique()
	GameManager.tema_atual = "missionarios"
	get_tree().change_scene_to_file("res://Scenes/ThemeIntro.tscn")

func _on_cotidiano_pressed() -> void:
	SoundManager.tocar_clique()
	GameManager.tema_atual = "cotidiano"
	get_tree().change_scene_to_file("res://Scenes/ThemeIntro.tscn")
	
func _on_plantas_pressed() -> void:
	SoundManager.tocar_clique()
	GameManager.tema_atual = "plantas"
	get_tree().change_scene_to_file("res://Scenes/ThemeIntro.tscn")
	
func _on_todos_pressed() -> void:
	SoundManager.tocar_clique()
	GameManager.tema_atual = "todos"
	get_tree().change_scene_to_file("res://Scenes/ThemeIntro.tscn")
