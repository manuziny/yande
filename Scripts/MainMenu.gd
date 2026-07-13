extends Control

func _on_play_button_pressed():
	SoundManager.tocar_clique()
	get_tree().change_scene_to_file("res://Scenes/ThemeSelect.tscn")
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MusicManager.tocar_musica(
		"res://Audio/MusicaGeral.ogg"
	)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_ranking_pressed() -> void:
	SoundManager.tocar_clique()
	get_tree().change_scene_to_file("res://Scenes/Ranking.tscn")


func _on_creditos_pressed() -> void:
	SoundManager.tocar_clique()
	get_tree().change_scene_to_file("res://Scenes/Creditos.tscn")
