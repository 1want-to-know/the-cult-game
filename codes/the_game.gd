extends Node2D

@export var gotla = preload("res://characters/gotla.tscn")
@export var prana = preload("res://characters/prana.tscn")


@onready var char_place1 = $place_char_appear1
@onready var char_place2 = $place_char_appear2

func _ready() -> void:
	ev.option_1.connect(_option_1)
	ev.option_2.connect(_option_2)
	ev.change_the_situation.connect(_test_change_situation)

func _option_1():
	match ev.situation:
		0:
			if char_place1.get_child_count() > 0:
				var current_char = char_place1.get_child(0)
				if current_char.stats.friend:
					print("gotowe")
				else:
					print("nie gotowe, szmato")
		1:
			if char_place1.get_child_count() > 0:
				var current_char = char_place1.get_child(0)
				if current_char.stats.friend:
					print('ty kurwo :/')
				else:
					print("print('ty kurwo :/')")
		2:
			print('no dobra, dość!')

func _option_2():
	match ev.situation:
		0:
			if char_place1.get_child_count() > 0:
				for old_child in $place_char_appear1.get_children():
					$place_char_appear1.remove_child(old_child)
					old_child.queue_free()
			
			var new_char = prana.instantiate()
			char_place1.add_child(new_char)
		1:
			if char_place2.get_child_count() > 0:
				for old_child in $place_char_appear2.get_children():
					$place_char_appear2.remove_child(old_child)
					old_child.queue_free()
			
			var new_char = gotla.instantiate()
			char_place2.add_child(new_char)
		2:
			print('no dobra, dość! 1')
	


func _test_change_situation():
	ev.situation += 1
	print(ev.situation)
