extends Control


func _to_main_menu() -> void:
	var root: Node = get_tree().root
	root.remove_child(get_tree().current_scene)
	root.add_child(Preloader.get_resource("MainMenu").instantiate())
