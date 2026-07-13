extends Control

signal continuar_pressionado

@onready var feedback_title: Label = $Panel/MarginContainer/VBoxContainer/FeedbackTitle
@onready var feedback_text: Label = $Panel/MarginContainer/VBoxContainer/FeedbackText
@onready var continue_button: Button = $Panel/MarginContainer/VBoxContainer/ContinueButton
@onready var dark_background: ColorRect = $DarkBackground
@onready var panel: Panel = $Panel

func _ready() -> void:
	visible = false
	scale = Vector2.ONE
	modulate.a = 1.0

func mostrar_feedback(
	acertou: bool,
	explicacao: String,
	resposta_correta: String = ""
) -> void:
	if acertou:
		feedback_title.text = "Correto!"
		feedback_text.text = explicacao
	else:
		feedback_title.text = "Incorreto"
		feedback_text.text = (
			"A resposta correta é:\n\n"
			+ resposta_correta
			+ "\n\n"
			+ explicacao
		)

	visible = true

	dark_background.modulate.a = 0.0
	panel.modulate.a = 0.0
	panel.scale = Vector2(0.85, 0.85)
	panel.pivot_offset = panel.size / 2.0

	var tween = create_tween()
	tween.set_parallel(true)

	tween.tween_property(
		dark_background,
		"modulate:a",
		1.0,
		0.2
	)

	tween.tween_property(
		panel,
		"modulate:a",
		1.0,
		0.25
	)

	tween.tween_property(
		panel,
		"scale",
		Vector2.ONE,
		0.25
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

func esconder() -> void:
	var tween = create_tween()
	tween.set_parallel(true)

	tween.tween_property(
		dark_background,
		"modulate:a",
		0.0,
		0.18
	)

	tween.tween_property(
		panel,
		"modulate:a",
		0.0,
		0.18
	)

	tween.tween_property(
		panel,
		"scale",
		Vector2(0.9, 0.9),
		0.18
	)

	await tween.finished

	visible = false

	dark_background.modulate.a = 1.0
	panel.modulate.a = 1.0
	panel.scale = Vector2.ONE

func _on_continue_button_pressed() -> void:
	SoundManager.tocar_clique()
	continuar_pressionado.emit()
