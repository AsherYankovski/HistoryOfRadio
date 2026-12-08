extends PopupMenu


func _ready() -> void:
	name = get_item_text(0)


func _on_language_selected(index: int) -> void:
	name = get_item_text(index)
