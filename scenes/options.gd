extends Panel


func _ready() -> void:
	pass


func _exit_options() -> void:
	visible = 0
	get_node("../MenuPanel").visible = 1


func _on_resolution_selected(id: int) -> void:
	if get_window().mode == 4:
		get_window().content_scale_size = Storage.resolutions[id]
	else:
		get_window().size = Storage.resolutions[id]
		get_window().content_scale_size = Storage.resolutions[id]


func _on_window_mode_selected(id: int) -> void:
	var window_size: Vector2i = get_window().content_scale_size
	match get_node("%Window mode/MenuBar").get_child(0).get_item_text(id):
		"Windowed":
			get_window().mode = Storage.window_modes["Windowed"]
			get_window().borderless = !Storage.window_modes["Borderless"]
			get_window().size = window_size
			get_window().content_scale_size = window_size
		"Borderless":
			get_window().mode = Storage.window_modes["Windowed"]
			get_window().borderless = Storage.window_modes["Borderless"]
			get_window().size = window_size
			get_window().content_scale_size = window_size
		"Fullscreen":
			get_window().mode = Storage.window_modes["Fullscreen"]
			get_window().borderless = !Storage.window_modes["Borderless"]
			get_window().content_scale_size = window_size
#			DisplayServer.window_set_size(window_size)
