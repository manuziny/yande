extends Control

@onready var background: TextureRect = $Background
@onready var title_label: Label = $TitleLabel
@onready var description_label: Label = $DescriptionLabel

var caminho_json: String = ""


func _ready() -> void:
	configurar_introducao()


func configurar_introducao() -> void:
	match GameManager.tema_atual:
		"epidemias":
			caminho_json = "res://Data/epidemias.json"

		"missionarios":
			caminho_json = "res://Data/missionarios.json"

		"cotidiano":
			caminho_json = "res://Data/cotidiano.json"

		"plantas":
			caminho_json = "res://Data/plantas.json"

		"todos":
			title_label.text = "Todos os temas"
			description_label.text = (
				"Prepare-se para uma jornada completa pela Amazônia Colonial. "
				+ "Você responderá perguntas sobre epidemias, missionários, "
				+ "cotidiano e plantas amazônicas."
			)
			MusicManager.tocar_musica(
				"res://Audio/todos.ogg"
			)
			return

		_:
			caminho_json = "res://Data/epidemias.json"

	carregar_dados_tema(caminho_json)


func carregar_dados_tema(caminho: String) -> void:
	var arquivo = FileAccess.open(caminho, FileAccess.READ)

	if arquivo == null:
		push_error("Não foi possível abrir o arquivo: " + caminho)
		return

	var texto = arquivo.get_as_text()
	arquivo.close()

	var json = JSON.new()
	var erro = json.parse(texto)

	if erro != OK:
		push_error(
			"Erro no JSON, linha %d: %s"
			% [json.get_error_line(), json.get_error_message()]
		)
		return

	var dados = json.data

	title_label.text = dados["tema"]
	description_label.text = dados.get(
		"descricao",
		"Prepare-se para iniciar este tema."
	)
	
	MusicManager.tocar_musica(dados["musica"])
	
func _on_start_button_pressed() -> void:
	SoundManager.tocar_clique()
	
	get_tree().change_scene_to_file(
		"res://Scenes/QuestionScene.tscn"
	)

func _on_back_button_pressed() -> void:
	SoundManager.tocar_clique()
	
	get_tree().change_scene_to_file(
		"res://Scenes/ThemeSelect.tscn"
	)
