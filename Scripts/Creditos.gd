extends VBoxContainer

@export var velocidade := 35.0

func _ready() -> void:
	MusicManager.tocar_musica(
		"res://Audio/MusicaGeral.ogg"
	)

func _process(delta):
	position.y -= velocidade * delta
	
func _on_menu_pressed() -> void:
	SoundManager.tocar_clique()

	get_tree().change_scene_to_file(
		"res://Scenes/MainMenu.tscn"
	)
