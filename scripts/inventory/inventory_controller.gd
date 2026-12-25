extends InventoryGrid


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_inventory"):
		_toggle()
		
		
func _toggle() -> void:
	visible = not visible
