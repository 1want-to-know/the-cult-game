extends Node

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
