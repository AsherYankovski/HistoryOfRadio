extends PopupMenu

@onready var BaseWindow: Node = get_tree().get_root()


func _process(_delta: float) -> void:
	match BaseWindow.mode+int(BaseWindow.borderless):
		0:
			name = "Windowed"
		1:
			name = "Borderless"
		4:
			name = "Fullscreen"
