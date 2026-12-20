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

var current_scene = {} #don't place it in any func!


func _ready() -> void:
	ev.option_1.connect(_option_1)
	ev.option_2.connect(_option_2)
	ev.change_the_situation.connect(_test_change_situation)
	
	var scene_file = FileAccess.get_file_as_string("res://resourses/scenes.json") #takes raw text
	current_scene = JSON.parse_string(scene_file) #makes raw text useable. u need current_scene at the start of the code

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
func _test_change_situation():
	ev.num_situation += 1
	#can you do sth with name current_situation for not mixing up with current_scene?
	ev.current_situation = ev.situations.values()[ev.num_situation]
	play_scene("101")


func play_scene(id: String) -> void:
	var scene = current_scene[id]
	add_new_child(char_place1)
	for line in scene["lines"]: #this cycle can create a lot of scenes thanks to scenes.json
		speak(line["slot"], line["text"])
		await wait(float(line["wait"]))
	options_text(id)
	del_all_speak_show_options()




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


func speak(dialog_place: String, text: String):
	match dialog_place:
		"1": diatext1.text = text
		"2": diatext2.text = text


func options_text(id: String) -> void:
	var scene = current_scene[id]
	option_button1.text = scene["options"][0]
	option_button2.text = scene["options"][1]


func del_all_speak_show_options() -> void:
	diatext1.text = ""
	diatext2.text = ""
	opti_buttons.visible = true
