extends TextureRect


func load_options(path: String) -> void:
	var config = ConfigFile.new()

	if config.load("path") != OK:
		print("Error while loading file")
		return

	get_node("Settings").set_window_mode(config.get_value("Options","Window mode","Windowed"),
																			 config.get_value("Options","Resolution",Vector2i(1600,900)))


func _ready() -> void:
	load_options(Storage.save_file_path+"user.cfg")


func _on_2d() -> void:
	var root: Node = get_tree().root
	root.remove_child(get_tree().current_scene)
	root.add_child(Preloader.get_resource("2D").instantiate())


func _on_3d() -> void:
	var root: Node = get_tree().root
	root.remove_child(get_tree().current_scene)
	root.add_child(Preloader.get_resource("3D").instantiate())


func _on_settings() -> void:
	get_node("Menu").visible = 0
	get_node("Settings").visible = 1
	pass


func _on_quit() -> void:
	get_tree().quit()


func _on_tree_entered() -> void:
	get_tree().set_current_scene(self)
