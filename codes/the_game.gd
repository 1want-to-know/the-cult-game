extends Node2D

func _ready() -> void:
	ev.option_1.connect(_option_1)
	ev.option_2.connect(_option_2)
	ev.change_the_situation.connect(_test_change_situation)

func _option_1():
	match ev.situation:
		0:
			if ev.gotla_opi.friend:
				print("gotowe")
			else:
				print("nie gotowe, szmato")
		1:
			print('ty kurwo :/')
		2:
			print('no dobra, dość!')

func _option_2():
	match ev.situation:
		0:
			print("gotowe1")
		1:
			print('ty kurwo :/ 1')
		2:
			print('no dobra, dość! 1')
	


func _test_change_situation():
	ev.situation += 1
	print(ev.situation)
