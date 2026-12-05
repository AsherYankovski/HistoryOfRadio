extends Panel


func _exit_hotkeys() -> void:
	visible = 0
	get_node("../Menu panel").visible = 1
