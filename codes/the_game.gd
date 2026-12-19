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
	match ev.situations.values()[ev.num_situation]:
		'nothing':
			pass
		'greetings_one':
			pass
		'shit?':
			print('no dobra, dość!')

func _option_2():
	match ev.situations.values()[ev.num_situation]:
		'nothing':
			pass
		'greetings_one':
			pass
		'shit?':
			print('no dobra, dość! 1')
	

func _test_change_situation():
	ev.num_situation += 1
	ev.current_situation = ev.situations.values()[ev.num_situation]
	print(ev.num_situation)
	print(ev.current_situation)
	match ev.situations.values()[ev.num_situation]:
		'greetings_one':
			add_new_child(char_place1)


#some useful funcs
func add_new_child(spawn):
	del_old_child(spawn)
	var new_char = gotla.instantiate()
	spawn.add_child(new_char)

func del_old_child(spawn):
	if spawn.get_child_count() > 0:
		for old_child in spawn.get_children():
			spawn.remove_child(old_child)
			old_child.queue_free()
