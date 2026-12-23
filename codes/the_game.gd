extends Node2D

@export var gotla = preload("res://characters/gotla.tscn")
@export var prana = preload("res://characters/prana.tscn")
@export var nuuooeaa = preload("res://characters/nuuooeaa.tscn")


@onready var char_place1 = $place_char_appear1
@onready var char_place2 = $place_char_appear2
@onready var char_place3 = $place_char_appear3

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
	spawn_character(gotla, char_place1)
	play_scene_before(ev.current_scene_id)


#without options
func play_scene_unoptions(id: String) -> void:
	ev.current_scene = scenes[id]
	for line in ev.current_scene["lines"]: #this cycle can create a lot of scenes thanks to scenes.json
		speak(line["text"])
		await wait(line["wait"])


#before the options
func play_scene_before(id: String) -> void:
	ev.current_scene = scenes[id]
	for line in ev.current_scene["lines"]: #this cycle can create a lot of scenes thanks to scenes.json
		speak(line["text"])
		await wait(line["wait"])
	options_text(id)
	del_all_speak_show_options()


#make options in their own files? But how to use commands like
#play_scene_before, get_tree().change_scene_to_file() etc. then?
func _option_1():
	match ev.current_scene["scene_name"]:
		"nothing":
			print("umm... it's just nothing, I can tell you.")
		"greetings_one":
			#refuse offer. Nah, i won't remember it and compare with real text. do sth with this
			ev.end_num = "end_1" #--END1:_SURPRIZE!--
			play_scene_after("101", 1)
			#extend by adding some dialog
			get_tree().change_scene_to_file("res://scenes/endings.tscn")
		"shit?":
			print("nu vitayu, shcho tobi skazhu...")

func _option_2():
	match ev.current_scene["scene_name"]:
		"nothing":
			print("umm... it's just nothing, I can tell you.")
		"greetings_one":
			#accept offer. Nah, i won't remember it and compare with real text. do sth with this
			ev.gotla_opi.pal = true
			play_scene_after("101", 2)
			await wait(1)
			play_scene_unoptions("102") #change scenes by this?
			spawn_character(nuuooeaa, char_place2)
			#But how to add characters line a normie guy, not like
			#psycho without any logic?
		"shit?":
			print("nu vitayu, shcho tobi skazhu...")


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
#wait... Am I supposed to write in what scene we'll go after each choise?
#I done this in options (play_scene_before), let's see where it'll provide me



#some useful funcs-----------------------------------------------
func spawn_character(char_name, spawnpnt):
	delete_character(spawnpnt)
	var new_char = char_name.instantiate()
	spawnpnt.add_child(new_char)


func delete_character(spawnpnt):
	if spawnpnt.get_child_count() > 0:
		for old in spawnpnt.get_children():
			spawnpnt.remove_child(old)
			old.queue_free()


func wait(sec: float):
	return get_tree().create_timer(sec).timeout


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
