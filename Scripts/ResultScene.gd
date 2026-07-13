extends Control

@onready var theme_label = $ThemeLabel
@onready var score_label = $ScoreLabel
@onready var message_label = $MessageLabel


func _ready() -> void:
	var pontuacao_maxima: int = GameManager.total_perguntas * 100
	var porcentagem: float = 0.0

	theme_label.text = "Tema concluído: " + formatar_nome_tema(
		GameManager.tema_atual
	)

	if pontuacao_maxima > 0:
		porcentagem = (
			float(GameManager.pontuacao)
			/ float(pontuacao_maxima)
		) * 100.0

	score_label.text = (
		"Pontuação: "
		+ str(GameManager.pontuacao)
		+ " / "
		+ str(pontuacao_maxima)
	)

	if porcentagem >= 100.0:
		message_label.text = "Excelente! Voce acertou todas as perguntas."
	elif porcentagem >= 60.0:
		message_label.text = "Muito bem! Voce compreendeu boa parte do conteudo."
	else:
		message_label.text = "Continue explorando e tente novamente."


func formatar_nome_tema(nome_tema: String) -> String:
	match nome_tema:
		"epidemias":
			return "Epidemias"
		"missionarios":
			return "Missionários"
		"cotidiano":
			return "Cotidiano"
		"plantas":
			return "Plantas Amazônicas"
		"todos":
			return "Todos os temas"
		_:
			return nome_tema.capitalize()


func _on_replay_button_pressed() -> void:
	SoundManager.tocar_clique()
	get_tree().change_scene_to_file(
		"res://Scenes/QuestionScene.tscn"
	)


func _on_menu_button_pressed() -> void:
	SoundManager.tocar_clique()
	get_tree().change_scene_to_file(
		"res://Scenes/MainMenu.tscn"
	)
