extends InventoryGrid


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_inventory"):
		_toggle()
		
		
func _toggle() -> void:
	var tween: Tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	if not visible:
		modulate.a = 0.0
		position.y += 20.0
		visible = true
		tween.tween_property(self, "modulate:a", 1.0, 0.2)
		tween.parallel().tween_property(self, "position:y", position.y - 20.0, 0.2)
	else:
		tween.tween_property(self, "modulate:a", 0.0, 0.15)
		tween.tween_callback(func() -> void: visible = false)
