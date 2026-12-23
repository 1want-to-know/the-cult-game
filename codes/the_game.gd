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


var diacount = 0
var scenes = {} #it has scenes all the scenes
#current_scene is in events.gd

func _ready() -> void:
	ev.option_1.connect(_option_1)
	ev.option_2.connect(_option_2)
	ev.change_the_situation.connect(_test_change_situation)
	
	var scene_file = FileAccess.get_file_as_string("res://resourses/scenes.json") #takes raw text
	scenes = JSON.parse_string(scene_file) #makes raw text useable.
	#You need also 'var scenes' at the start of the code


func _test_change_situation(): #and you then need funcs for each scene?
	add_new_child(char_place1)
	play_scene_before(ev.current_scene_id)


#before the options
func play_scene_before(id: String) -> void:
	ev.current_scene = scenes[id]
	for line in ev.current_scene["lines"]: #this cycle can create a lot of scenes thanks to scenes.json
		speak(line["text"])
		await wait(line["wait"])
	options_text(id)
	del_all_speak_show_options()


#after the options
func play_scene_after(id: String, option: int) -> void:
	hide_options()
	ev.current_scene = scenes[id]
	if option == 1:
		for line in ev.current_scene["lines_after1"]:
			speak(line["text1"])
			await wait(line["wait1"])
	elif option == 2:
		for line in ev.current_scene["lines_after2"]:
			speak(line["text2"])
			await wait(line["wait2"])


func _option_1():
	match ev.current_scene["scene_name"]:
		"nothing":
			print("umm... it's just nothing, I can tell you.")
		"greetings_one":
			#refuse offer. Nah, i won't remember it and compare with real text. do sth with this
			ev.end_num = "end_1" #--END1:_SURPRIZE!--
			play_scene_after("101", 1)
			get_tree().change_scene_to_file("res://scenes/endings.tscn")
		"shit?":
			print("no dobra, dość!")

func _option_2():
	match ev.current_scene["scene_name"]:
		"nothing":
			print("umm... it's just nothing, I can tell you.")
		"greetings_one":
			#accept offer. Nah, i won't remember it and compare with real text. do sth with this
			play_scene_after("101", 2)
		"shit?":
			print("no dobra, dość! 1")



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


#here you write func so you dont need an id for place!!!
func speak(text: String):
	if diacount <= 1: diacount += 1
	elif diacount > 1 or diacount < 0: diacount = 1
	else: print("diacount is out of range?", diacount)
	
	if diacount == 1: diatext1.text = text
	elif diacount == 2: diatext2.text = text
	else: print("ERRAR: idk wha'ts going on", diacount)


func options_text(id: String) -> void:
	var scene = scenes[id]
	option_button1.text = scene["options"][0]
	option_button2.text = scene["options"][1]


func del_all_speak_show_options() -> void:
	diacount = 0
	diatext1.text = ""
	diatext2.text = ""
	opti_buttons.visible = true

func hide_options() -> void:
	opti_buttons.visible = false
