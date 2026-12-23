extends Node


var held_item: ItemData = null
var held_quantity: int = 0
var source_slot: ItemSlot = null
var hovered_slot: ItemSlot = null


func pickup(slot: ItemSlot) -> void:
	if slot.item_data == null:
		return
	
	held_item = slot.item_data
	held_quantity = slot.quantity
	source_slot = slot
	slot.set_item(null, 0)
	
func cancel_pickup() -> void:
	if source_slot != null:
		source_slot.set_item(held_item, held_quantity)
	
	_clear()
	
func _clear() -> void:
	held_item = null
	held_quantity = 0
	source_slot = null
	

func set_hovered(slot: ItemSlot) -> void:
	hovered_slot = slot


func clear_hovered(slot: ItemSlot) -> void:
	if hovered_slot == slot:
		hovered_slot = null
		

func _input(event: InputEvent) -> void:
	if not event is InputEventMouseButton:
		return
		
	var mb := event as InputEventMouseButton
	if mb.button_index == MOUSE_BUTTON_LEFT and not mb.pressed:
		if hovered_slot != null:
			drop_on(hovered_slot)
			

func drop_on(target: ItemSlot) -> void:
	if held_item == null:
		return
		
	if target.item_data == null:
		target.set_item(held_item, held_quantity)
		target.reset_highlight()
		_clear()
		return 
	
	_try_stack(target) 
	
func _try_stack(target: ItemSlot) -> void:
	if target.item_data.id != held_item.id:
		#TODO Swap target item 
		_swap(target)
		return
		
	var space: int = target.item_data.max_stack_size - target.quantity
	if space <= 0:
		#TODOD swap target item
		_swap(target)
		return 
	
	var transfer: int = mini(held_quantity, space)
	target.quantity += transfer
	held_quantity -= transfer
	target.refresh()
	target.reset_highlight()
	
	if held_quantity <= 0:
		_clear()
	elif source_slot != null:
		source_slot.set_item(held_item, held_quantity)
		_clear()
	
	
func _swap(target: ItemSlot) -> void:
	var temp_item: ItemData = target.item_data
	var temp_qty: int = target.quantity
	target.set_item(held_item, held_quantity)
	target.reset_highlight()
	if source_slot != null:
		source_slot.set_item(temp_item, temp_qty)
	_clear()
	
	
