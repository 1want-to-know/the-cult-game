extends Node2D

@export var gotla = preload("res://persons/gotla.tscn")
@export var prana = preload("res://persons/prana.tscn")
@export var nuuooeaa = preload("res://persons/nuuooeaa.tscn")

#i think there's better solution!
@onready var persons_str_to_value = {
	"gotla": gotla,
	"prana": prana,
	"nuuooeaa": nuuooeaa
}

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
	play_scene(ev.current_scene_id)

#am i going also to create a file only for creating a scene by
#adding background, clouds etc?

func play_scene(id: String) -> void:
	ev.current_scene = scenes[id]
	for step in ev.current_scene["steps"]:
		if step.has("text"):
			speak(step["text"])
			await get_tree().create_timer(step["w_ntd"]).timeout
			#w_ntd means wait_needtodelete since i'll add autocounting time
		#other commands
		elif step.has("wait"):
			await get_tree().create_timer(step["wait"]).timeout
		elif step.has("spawn_char"):
			spawn_person(step["spawn_char"], step["spawn_place"])
		elif step.has("delete_char"):
			delete_person(step["delete_char"])
		elif step.has("move_to_end"):
			print(step["move_to_end"])
			move_to_end(step["move_to_end"])
		elif step.has("change_opinion"):
			var chop = step["change_opinion"]
			change_opinion(chop["char"], chop["opinion"], chop["state"])
	#options
	if ev.current_scene.has("options"):
		del_all_speak_show_options(id)
	else: print("ERROR: there's no options in ", ev.current_scene["scene_name"])


func move_to_end(ending):
	ev.end_num = ending
	get_tree().change_scene_to_file("res://scenes/endings.tscn")

#Want to delete option1 and option2?
func _option_1():
	hide_options()
	match ev.current_scene["scene_name"]:
		"nothing":
			print("umm... it's just nothing, I can tell you.")
		"greetings_one":
			play_scene("101_1")
		"shit?":
			print("nu vitayu, shcho tobi skazhu...")

func _option_2():
	hide_options()
	match ev.current_scene["scene_name"]:
		"nothing":
			print("umm... it's just nothing, I can tell you.")
		"greetings_one":
			play_scene("101_2")
		"shit?":
			print("nu vitayu, shcho tobi skazhu...")



#some useful funcs-----------------------------------------------
func spawn_person(char_name, spawnpnt):
	var char_str_to_value = persons_str_to_value[char_name]
	# ⬆️ makes char_name's string a valuable by looking at the table
	var pos = Vector2i(spawnpnt[0], spawnpnt[1])
	
	var new_char = char_str_to_value.instantiate()
	add_child(new_char)
	new_char.position = pos


func delete_person(char_name):
	#in here you need only name of a person you want to delete
	for old in get_children():
		if old.name == char_name:
			remove_child(old)
			old.queue_free()
		else: pass


func change_opinion(person, opinion, state):
	ev[person][opinion] = state
	print(person)
	print(opinion)
	print(ev[person][opinion])
	


func speak(text: String):
	if diacount <= 1: diacount += 1
	elif diacount > 1 or diacount < 0: diacount = 1
	else: print("diacount is out of range?", diacount)
	
	if diacount == 1: diatext1.text = text
	elif diacount == 2: diatext2.text = text
	else: print("ERRAR: idk wha'ts going on", diacount)


func del_all_speak_show_options(id) -> void:
	diacount = 0
	options_text(id)
	diatext1.text = ""
	diatext2.text = ""
	opti_buttons.visible = true


func options_text(id: String) -> void:
	var scene = scenes[id]
	option_button1.text = scene["options"][0]
	option_button2.text = scene["options"][1]


func hide_options() -> void:
	opti_buttons.visible = false
