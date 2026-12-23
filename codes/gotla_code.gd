extends CharacterBody2D

@export var stats: opi_stats

func _ready() -> void:
	ev.gotla_opi = stats
	print(stats)
