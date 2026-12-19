extends CharacterBody2D

@onready var char1s = get_node("char1") #it's his sprite

func _ready() -> void:
	ev.option_1.connect(_option_1)
	ev.option_2.connect(_option_2)


func _option_1():
	match ev.situations.values()[ev.num_situation]:
		'nothing':
#			if ev.prana_opi.friend:
			char1s.animation = "default_costume"
#			else: pass

func _option_2():
	match ev.situations.values()[ev.num_situation]:
		'nothing':
			char1s.animation = "default"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
