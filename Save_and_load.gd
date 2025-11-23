extends Node2D

var var_a: int = 12

var var_b: int = 21

var save_path := "user://save_data.json"

func save_game():
	var data := {
		"var_a": var_a,
		"var_b": var_b
	}
	
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	if file == null:
		push_error("could not save")
		return
	
	file.store_string(JSON.stringify(data))
	file.close()
	
	print("saved:", data)
	
func load_game():
	if not FileAccess.file_exists(save_path):
		print("no file found")
		return
	
	var file = FileAccess.open(save_path, FileAccess.READ)
	if file == null:
		push_error("could not read")
		return
	
	var text := file.get_as_text()
	file.close()
	
	var data = JSON.parse_string(text)
	if data == null:
		push_error("file corrupted or invalid")
		return
	
	var_a = data.get("var_a", var_a)
	var_b = data.get("var_b", var_b)
	
	print("loaded:", data)


func _on_save_pressed() -> void:
	save_game()


func _on_load_pressed() -> void:
	load_game()


func _on_addb_pressed() -> void:
	var_b += 1
	print(var_b)


func _on_adda_pressed() -> void:
	var_a += 1
	print(var_a)
