extends CharacterBody2D

@export var stats: char_stats

func _ready() -> void:
	ev.change_opinion.connect(_change_op)

func _change_op():
	if FriendChar1.stats.friend == true:
		print("changed")
		FriendChar1.stats.friend == false
	else:
		print("changed12")
		FriendChar1.stats.friend == true
