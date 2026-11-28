extends Button

func _on_pressed() -> void:
	ev.change_opinion.emit()
