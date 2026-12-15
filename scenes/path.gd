extends VBoxContainer


func _ready() -> void:
	get_node("PathEdit").placeholder_text = Storage.save_file_path


func _on_editing_toggled(_toggled_on: bool) -> void:
	var state: Node = get_node("BottomText")
	var line_edit: Node = get_node("PathEdit")
	var path: String = format_path(line_edit.text)
	# Проверка существует и доступен ли указанный путь
	if DirAccess.dir_exists_absolute(path) && DirAccess.open(path):
		Storage.save_file_path = path
		line_edit.text = path
		state.text = "Dirrectory exists and accessable"
	else:
		state.text = "Error"


func format_path(path: String) -> String:
	path = path.replace("\\","/")
	return path
