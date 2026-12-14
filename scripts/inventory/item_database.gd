extends Node

const _ITEMS: Array[ItemData] = [
	preload("res://assets/item_computer_part.tres"),
	preload("res://assets/item_health_potion.tres"),
	preload("res://assets/item_pickaxe.tres"),
	preload("res://assets/item_axe.tres"),
]

var _lookup: Dictionary[StringName, ItemData] = {}

func _ready() -> void:
	for item: ItemData in _ITEMS:
		_lookup[item.id] = item
		
		
func get_item(id: StringName) -> ItemData:
	return _lookup.get(id, null)
	
