extends Node


var held_item: ItemData = null
var held_quantity: int = 0
var source_slot: ItemSlot = null
var hovered_slot: ItemSlot = null
var _is_split: bool = false

func pickup(slot: ItemSlot) -> void:
	if slot.item_data == null:
		return
	
	held_item = slot.item_data
	held_quantity = slot.quantity
	source_slot = slot
	_is_split = false
	slot.set_item(null, 0)
	

func pickup_split(slot: ItemSlot) -> void:
	if slot.item_data == null or slot.quantity <= 1:
		return
		
	var split_qty: int = slot.quantity >> 1
	held_item = slot.item_data
	held_quantity = split_qty
	source_slot = slot
	_is_split = true
	slot.quantity -= split_qty
	slot.refresh()	

	
func cancel_pickup() -> void:
	if source_slot != null:
		if _is_split:
			source_slot.quantity += held_quantity
			source_slot.refresh()
		else:
			source_slot.set_item(held_item, held_quantity)
	
	_clear()


func discard_held() -> void:
	_clear()

	
func _clear() -> void:
	held_item = null
	held_quantity = 0
	source_slot = null
	_is_split = false
	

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
		elif held_item != null:
			discard_held() 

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
		if _is_split:
			source_slot.quantity += held_quantity
			source_slot.refresh()
		else:
			source_slot.set_item(held_item, held_quantity)
		_clear()
	
	
func _swap(target: ItemSlot) -> void:
	if _is_split:
		source_slot.quantity += held_quantity
		source_slot.refresh()
		target.reset_highlight()
		_clear()
		return
	
	
	var temp_item: ItemData = target.item_data
	var temp_qty: int = target.quantity
	target.set_item(held_item, held_quantity)
	target.reset_highlight()
	if source_slot != null:
		source_slot.set_item(temp_item, temp_qty)
	_clear()
	
	
