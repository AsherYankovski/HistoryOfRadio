extends Panel


var current_button: Button

@onready var doide_button: Button			= get_node("ScrollContainer/Parameters/Diode/diode_button")
@onready var coil_button: Button			= get_node("ScrollContainer/Parameters/Coil/coil_button")
@onready var resitor_button: Button		= get_node("ScrollContainer/Parameters/Resistor/resistor_button")
@onready var capasitor_button: Button	= get_node("ScrollContainer/Parameters/Capasitor/capasitor_button")

func _exit_hotkeys() -> void:
	visible = 0
	get_node("../MenuPanel").visible = 1


func _ready() -> void:
	doide_button.pressed.connect(_on_button_pressed.bind(doide_button))
	coil_button.pressed.connect(_on_button_pressed.bind(coil_button))
	resitor_button.pressed.connect(_on_button_pressed.bind(resitor_button))
	capasitor_button.pressed.connect(_on_button_pressed.bind(capasitor_button))


func _on_button_pressed(button: Button) -> void:
	current_button = button
	current_button.text = "Press any button"


func _input(event: InputEvent) -> void:
	if !current_button:
		return

	if event is InputEventKey:
		if !InputMap.get(current_button.name):
			InputMap.add_action(current_button.name)

		InputMap.action_add_event(current_button.name,event)
		current_button.text = event.as_text()

		current_button = null
