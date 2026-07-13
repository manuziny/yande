extends Control

@onready var question_label = $Pergunta
@onready var button_a = $VBoxContainer/ButtonA
@onready var button_b = $VBoxContainer/ButtonB
@onready var button_c = $VBoxContainer/ButtonC
@onready var button_d = $VBoxContainer/ButtonD
@onready var progress_bar = $ProgressBar
@onready var tema_label = $Tema
@onready var imagem = $Imagem
@onready var feedback_popup = $FeedbackPopup

var indice_atual: int = 0
var respondida: bool = false
var perguntas: Array = []
var resposta_correta_atual: int = 0

func _ready():
	GameManager.pontuacao = 0
	indice_atual = 0
	
	configurar_tema()
	GameManager.total_perguntas = perguntas.size()
	
	if perguntas.is_empty():
		push_error("Nenhuma pergunta foi carregada.")
		return
	
	progress_bar.min_value = 0
	progress_bar.max_value = perguntas.size()
	progress_bar.value = 0
	mostrar_pergunta()
	
func carregar_json(caminho: String) -> void:
	var arquivo = FileAccess.open(caminho, FileAccess.READ)

	if arquivo == null:
		push_error("Não foi possível abrir: " + caminho)
		return

	var texto = arquivo.get_as_text()
	arquivo.close()
	var json = JSON.new()
	var erro = json.parse(texto)
	if erro != OK:
		push_error("Erro ao ler JSON.")
		return

	var dados = json.data

	tema_label.text = "Tema: " + dados["tema"]
	imagem.texture = load(dados["background"])
	perguntas = dados["perguntas"]
	
	MusicManager.tocar_musica(dados["musica"])

func configurar_tema():

	match GameManager.tema_atual:
		"epidemias":
			carregar_json("res://Data/epidemias.json")

		"missionarios":
			carregar_json("res://Data/missionarios.json")

		"cotidiano":
			carregar_json("res://Data/cotidiano.json")

		"plantas":
			carregar_json("res://Data/plantas.json")
		
		"todos":
			configurar_modo_todos()

		_:
			GameManager.tema_atual = "epidemias"
			carregar_json("res://Data/epidemias.json")
			
func mostrar_pergunta() -> void:
	respondida = false

	var pergunta_atual = perguntas[indice_atual]

	question_label.text = pergunta_atual["pergunta"]

	var alternativas_embaralhadas: Array = []

	for i in range(pergunta_atual["alternativas"].size()):
		alternativas_embaralhadas.append({
			"texto": pergunta_atual["alternativas"][i],
			"correta": i == pergunta_atual["correta"]
		})

	alternativas_embaralhadas.shuffle()

	button_a.text = alternativas_embaralhadas[0]["texto"]
	button_b.text = alternativas_embaralhadas[1]["texto"]
	button_c.text = alternativas_embaralhadas[2]["texto"]
	button_d.text = alternativas_embaralhadas[3]["texto"]

	for i in range(alternativas_embaralhadas.size()):
		if alternativas_embaralhadas[i]["correta"]:
			resposta_correta_atual = i
			break

	feedback_popup.visible = false

	button_a.disabled = false
	button_b.disabled = false
	button_c.disabled = false
	button_d.disabled = false

	progress_bar.value = indice_atual

func pegar_texto_resposta_correta() -> String:
	match resposta_correta_atual:
		0:
			return button_a.text
		1:
			return button_b.text
		2:
			return button_c.text
		3:
			return button_d.text
		_:
			return ""

func verificar_resposta(resposta_escolhida: int) -> void:
	if respondida:
		return

	respondida = true

	var pergunta_atual = perguntas[indice_atual]
	var acertou: bool = resposta_escolhida == resposta_correta_atual

	if acertou:
		GameManager.pontuacao += 100
		SoundManager.tocar_acerto()

		feedback_popup.mostrar_feedback(
			true,
			pergunta_atual["explicacao"]
		)
	else:
		SoundManager.tocar_erro()
		feedback_popup.mostrar_feedback(
			false,
			pergunta_atual["explicacao"],
			pegar_texto_resposta_correta()
		)

	button_a.disabled = true
	button_b.disabled = true
	button_c.disabled = true
	button_d.disabled = true

	progress_bar.value = indice_atual + 1

func ler_perguntas_json(caminho: String) -> Array:
	var arquivo = FileAccess.open(caminho, FileAccess.READ)

	if arquivo == null:
		push_error("Não foi possível abrir o arquivo: " + caminho)
		return []

	var texto = arquivo.get_as_text()
	arquivo.close()

	var json = JSON.new()
	var erro = json.parse(texto)

	if erro != OK:
		push_error(
			"Erro no JSON %s, linha %d: %s"
			% [caminho, json.get_error_line(), json.get_error_message()]
		)
		return []

	var dados = json.data

	if typeof(dados) != TYPE_DICTIONARY:
		push_error("O arquivo não possui a estrutura esperada: " + caminho)
		return []

	if not dados.has("perguntas"):
		push_error("O JSON não possui o campo 'perguntas': " + caminho)
		return []

	return dados["perguntas"].duplicate(true)

func configurar_modo_todos() -> void:
	tema_label.text = "Tema: Todos"

	imagem.texture = load(
		"res://Assets/Backgrounds/TodosBackground.png"
	)

	MusicManager.tocar_musica(
	"res://Audio/Todos.ogg"
	)

	perguntas.clear()

	perguntas.append_array(
		ler_perguntas_json("res://Data/epidemias.json")
	)

	perguntas.append_array(
		ler_perguntas_json("res://Data/missionarios.json")
	)

	perguntas.append_array(
		ler_perguntas_json("res://Data/cotidiano.json")
	)

	perguntas.append_array(
		ler_perguntas_json("res://Data/plantas.json")
	)

	perguntas.shuffle()

func _on_button_a_pressed() -> void:
	verificar_resposta(0)

func _on_button_b_pressed() -> void:
	verificar_resposta(1)

func _on_button_c_pressed() -> void:
	verificar_resposta(2)

func _on_button_d_pressed() -> void:
	verificar_resposta(3)

func _on_next_pressed() -> void:
	indice_atual += 1

	if indice_atual < perguntas.size():
		mostrar_pergunta()
	else:
		get_tree().change_scene_to_file(
			"res://Scenes/ResultScene.tscn"
		)


func _on_pop_up_continuar_pressionado() -> void:
	feedback_popup.esconder()

	indice_atual += 1

	if indice_atual < perguntas.size():
		mostrar_pergunta()
	else:
		get_tree().change_scene_to_file(
			"res://Scenes/ResultScene.tscn"
		)
