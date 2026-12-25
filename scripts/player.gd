extends Node


@export var inventory: InventoryGrid


func _ready() -> void:
	call_deferred("_populate_test_items")


func _populate_test_items() -> void:
	var potion: ItemData = ItemDatabase.get_item(&"health_potion")
	var success: bool = inventory.add_item(potion, 15)
	if not success:
		print("Inventory full!")
