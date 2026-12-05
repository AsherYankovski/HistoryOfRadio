extends CanvasLayer

var f1 = [0,0,0]
var blocks = {"Panel":0, "Plate":1, "Base":2}

signal paste_block(b: String)
signal delete_block(b: String)
func _ready() -> void:
	pass


func _on_block_button_down(b) -> void:
	var k = blocks[b]
	if not f1[k]:
		paste_block.emit(b)
		f1[k] = not f1[k]
	else:
		delete_block.emit(b)
		f1[k] = not f1[k] 
