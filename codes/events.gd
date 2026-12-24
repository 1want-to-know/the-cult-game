extends Node

#this is nessesar
var current_scene_id = "101_0"
var current_scene = {} # it has chosen scene by its id
var end_num = ""

#signals
signal option_1
signal option_2
signal change_the_situation
signal change_opinion

#character's opinions
@export var gotla_opi: opi_stats
@export var prana_opi: opi_stats
@export var nuuooeaa_opi: opi_stats
