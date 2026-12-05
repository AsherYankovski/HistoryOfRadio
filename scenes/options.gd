extends Panel


func _exit_options() -> void:
	visible = 0
	get_node("../Menu panel").visible = 1
