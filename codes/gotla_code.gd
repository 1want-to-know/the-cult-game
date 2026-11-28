extends CharacterBody2D

@export var stats: opi_stats

func _ready() -> void:
	ev.gotla_opi = stats
	ev.change_opinion.connect(_change_op)
	print(stats)

func _change_op():
	ev.gotla_opi.friend = not ev.gotla_opi.friend
	print(ev.gotla_opi.friend)
