extends Panel


@onready var options_values: Dictionary = {"Resolution":Vector2i(1600,900),
																					 "Window mode":"Windowed"}


func save_configs() -> void:
	var configs: ConfigFile = ConfigFile.new()
	for i in options_values:
		configs.set_value("Options",i,options_values[i])
	if configs.save(Storage.save_file_path+"user.cfg"):
		print("Couldn't save config file")


func set_windowed_mode(resolution: Vector2i, content_scale: Vector2i) -> void:
	get_window().mode = Storage.window_modes["Windowed"]
	get_window().borderless = !Storage.window_modes["Borderless"]
	get_window().size = resolution
	get_window().content_scale_size = content_scale
	
	
func set_borderless_mode(resolution: Vector2i, content_scale: Vector2i) -> void:
	get_window().mode = Storage.window_modes["Windowed"]
	get_window().borderless = Storage.window_modes["Borderless"]
	get_window().size = resolution
	get_window().content_scale_size = content_scale


func set_fullscreen_mode(resolution: Vector2i) -> void:
	get_window().mode = Storage.window_modes["Fullscreen"]
	get_window().borderless = !Storage.window_modes["Borderless"]
	get_window().content_scale_size = resolution


func _ready() -> void:
	pass


func _exit_options() -> void:
	save_configs()
	visible = 0
	get_node("../MenuPanel").visible = 1


func _on_resolution_selected(id: int) -> void:
	var selected_resolution = Storage.resolutions[id]
	options_values["Resolution"] = selected_resolution
	if get_window().mode == 4:
		get_window().content_scale_size = selected_resolution
	else:
		get_window().size = selected_resolution


func _on_window_mode_selected(id: int) -> void:
	var window_size: Vector2i = get_window().size
	var content_scale: Vector2i = get_window().content_scale_size
	var selected_mode: String = get_node("%Window mode/MenuBar").get_child(0).get_item_text(id)
	options_values["Window mode"] = selected_mode
	match selected_mode:
		"Windowed":
			set_windowed_mode(window_size,content_scale)
		"Borderless":
			set_borderless_mode(window_size,content_scale)
		"Fullscreen":
			set_fullscreen_mode(window_size)


func _always_on_top_toggeled(toggled_on: bool) -> void:
	get_tree().root.always_on_top = toggled_on
