extends Node2D

var ends = {}


func _ready() -> void:
	var ending_file = FileAccess.get_file_as_string("res://resourses/endings.json")
	ends = JSON.parse_string(ending_file)
	var cur_end = ends["end_1"]
	print(cur_end["name"])
	$background.texture = load(cur_end["end_background"])
	$ending_name.text = cur_end["name"]
	$descript.text = cur_end["description"]
