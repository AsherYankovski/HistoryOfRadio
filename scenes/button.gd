extends Button

@export var Name: String = "Diode"
@export var Value: String = "SRSh"
#@expor var Shortcut: String = ""


func _ready() -> void:
	get_node("Name").text = Name
	get_node("Value").text = Value
	get_node("Element").region_rect = Storage.textures[Name]

	if shortcut == null:
		get_node("Shortcut").text = Name[0]
		pass
	elif shortcut.has_valid_event():
		get_node("Shortcut").text = shortcut.get_as_text()[0]
