extends Panel


func _enter_menu() -> void:
	visible = 1
	get_node("../Mask").visible = 1
	get_node("../Menu button").visible = 0


func _exit_menu() -> void:
	visible = 0
	get_node("../Mask").visible = 0
	get_node("../Menu button").visible = 1


func _quit() -> void:
	get_tree().quit()


func _open_options() -> void:
	get_node("../Options").visible = 1
	visible = 0


func _open_hotckeys() -> void:
	get_node("../Hotkeys").visible = 1
	visible = 0
