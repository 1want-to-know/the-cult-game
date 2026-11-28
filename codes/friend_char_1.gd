extends CharacterBody2D

@export var stats: char_stats

func _ready() -> void:
	ev.change_opinion.connect(_change_op)

func _change_op():
	FriendChar1.stats.friend = !FriendChar1.stats.friend
	print(FriendChar1.stats.friend)
