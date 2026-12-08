extends PopupMenu

@onready var BaseWindow: Node = get_tree().get_root()

func _ready() -> void:
	for i: Vector2i in Storage.resolutions:
		add_item(str(i[0])+"x"+str(i[1]))


func _process(_delta: float) -> void:
	if BaseWindow.mode == 4:
		name = str(BaseWindow.content_scale_size[0])+"x"+str(BaseWindow.content_scale_size[1])
	else:
		name = str(BaseWindow.size[0])+"x"+str(BaseWindow.size[1])
