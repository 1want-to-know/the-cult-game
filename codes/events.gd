extends Node

#i'll change it into string with names of the situations
var situations = {
	100: 'nothing',
	101: 'greetings_one',
	666: 'shit?'
} # 100, 101 etc. are id, not num_situation. idk it's for future i guess... oops, yagni(

var num_situation = 0
var current_situation = situations.values()[num_situation]

#signals
signal option_1
signal option_2
signal change_the_situation
signal change_opinion

#character's opinions
@export var gotla_opi: opi_stats
@export var prana_opi: opi_stats
