extends Node2D

@export var gotla = preload("res://characters/gotla.tscn")
@export var prana = preload("res://characters/prana.tscn")


@onready var char_place1 = $place_char_appear1
@onready var char_place2 = $place_char_appear2

@onready var diatext1 = $user_ui/dialog1
@onready var diatext2 = $user_ui/dialog2


@onready var opti_buttons = $user_ui/buttons
@onready var option_button1 = $user_ui/buttons/option1
@onready var option_button2 = $user_ui/buttons/option2

func _ready() -> void:
	ev.option_1.connect(_option_1)
	ev.option_2.connect(_option_2)
	ev.change_the_situation.connect(_test_change_situation)

func _option_1():
	match ev.situations.values()[ev.num_situation]:
		"nothing":
			pass
		"greetings_one":
			pass
		"shit?":
			print("no dobra, dość!")

func _option_2():
	match ev.situations.values()[ev.num_situation]:
		"nothing":
			pass
		"greetings_one":
			pass
		"shit?":
			print("no dobra, dość! 1")
	

#it's gonna be a god func, not good. i need to seperate count and situations
#make situations as a file?
func _test_change_situation():
	ev.num_situation += 1
	ev.current_situation = ev.situations.values()[ev.num_situation]
	match ev.situations.values()[ev.num_situation]:
		"greetings_one":
			add_new_child(char_place1)
			speak(1, "101_1")
			await wait(1.5)
			speak(2, "101_2")
			await wait(1)
			speak(1, "101_3")
			await wait(2)
			del_all_speak()
			show_options()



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


func wait(sec: float):
	return get_tree().create_timer(sec).timeout


func speak(dialog_num: int, id: String):
	match dialog_num:
		1: diatext1.text = ev.dialogs[id]
		2: diatext2.text = ev.dialogs[id]


func del_all_speak() -> void:
	diatext1.text = ""
	diatext2.text = ""

func show_options() -> void:
	opti_buttons.visible = true
