extends ResourcePreloader

var textures: Dictionary = {"Element": Rect2(0,0,0,0),
														"Diode": Rect2(7,7,600,200),
														"Capasitor": Rect2(7,257,600,200),
														"Coil": Rect2(7,501,600,113),
														"Resitor": Rect2(7,651,600,110)}

var resolutions: Array = [Vector2i(640,480),Vector2i(800,600),
													Vector2i(1024,768),Vector2i(1128,634),
													Vector2i(1280,720),Vector2i(1280,1024),
													Vector2i(1366,768),Vector2i(1600,900),
													Vector2i(1680,1050),Vector2i(1760,990),
													Vector2i(1920,1080)]

var window_modes: Dictionary = {"Windowed": DisplayServer.WINDOW_MODE_WINDOWED,
																"Fullscreen": DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN,
																"Borderless": DisplayServer.WINDOW_FLAG_BORDERLESS}

var save_file_path: String = "res://"

var hotkeys_2d: Dictionary = {"diode_button":"Diode",
															"coil_button":"Coil",
															"resistor_button":"Resitor",
															"capasitor_button":"Capasitor"}

# Нужно будет для создания большого аталаса текстур
# Изучить .sid формат
# const SAVE_PATH = "res://GlobalData.sid"

# var config = ConfigFile.new()

# func _ready() -> void:
# config.set_value("")
