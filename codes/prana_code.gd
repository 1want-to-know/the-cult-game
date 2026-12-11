extends CharacterBody2D

@export var stats: opi_stats

func _ready() -> void:
	ev.change_opinion.connect(_change_op)
	print(stats)

func _change_op():
	stats.friend = not stats.friend
	print("prana ", stats.friend)
