extends Control

@onready var selector_button = $Selector2
@onready var vbox = $VBoxContainer
@onready var buttons = vbox.get_children()
@onready var language_label = $"../Control/Language_label"  # Adjust if needed

func _ready():
	vbox.visible = false

	# Initialize selector button and label with current language
	update_selector_text(GameConfig.en_ar_tr)
	update_external_language_label(GameConfig.en_ar_tr)

	# Connect option buttons to selection handler
	for btn in buttons:
		btn.pressed.connect(Callable(self, "_on_language_selected").bind(btn.text))

	# Connect selector button toggle
	selector_button.pressed.connect(Callable(self, "_on_selector_pressed"))

func _on_selector_pressed():
	vbox.visible = not vbox.visible

func _on_language_selected(selected_lang: String):
	GameConfig.en_ar_tr = selected_lang
	update_selector_text(selected_lang)
	update_external_language_label(selected_lang)
	vbox.visible = false

func update_selector_text(lang: String) -> void:
	# Show abbreviated language on the button, e.g. "Language: eng"
	var abbrev = lang.substr(0, 3).to_lower()
	selector_button.text = "Language: " + abbrev

func update_external_language_label(lang: String) -> void:
	if language_label:
		language_label.text = lang.capitalize()
	else:
		print("⚠️ language_label node is null")
