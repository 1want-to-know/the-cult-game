extends CharacterBody2D

@export var stats: char_stats

func _ready() -> void:
	ev.friend_char1_stats = stats
	ev.change_opinion.connect(_change_op)
	print(stats)

func _change_op():
	ev.friend_char1_stats.friend = not ev.friend_char1_stats.friend
	print(ev.friend_char1_stats.friend)
