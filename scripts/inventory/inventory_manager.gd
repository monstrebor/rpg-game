extends Node


var held_item: ItemData = null
var held_quantity: int = 0
var source_slot: ItemSlot = null 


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
