class_name InventoryGrid
extends PanelContainer


const SLOT_SCENE: PackedScene = preload("res://scenes/inventory/item_slot.tscn")


@export var slot_count: int = 35
@onready var slot_grid: GridContainer = $VBoxContainer/ScrollContainer/SlotGrid


func _ready() -> void:
	_build_slots()
	
func _build_slots() -> void:
	for i: int in slot_count:
		var slot: ItemSlot = SLOT_SCENE.instantiate()
		slot_grid.add_child(slot)

	#TODO: DELETE AFTER TESTING
	var slot_zero: ItemSlot = slot_grid.get_child(0) as ItemSlot
	var health_potion: ItemData = ItemDatabase.get_item(&"health_potion")
	slot_zero.set_item(health_potion, 3)
	
	var slot_two: ItemSlot = slot_grid.get_child(2) as ItemSlot
	slot_two.set_item(health_potion, 8)
	
	var slot_four: ItemSlot = slot_grid.get_child(4) as ItemSlot
	var pickaxe: ItemData = ItemDatabase.get_item(&"pickaxe")
	slot_four.set_item(pickaxe)

	var slot_nine: ItemSlot = slot_grid.get_child(9) as ItemSlot
	var computer_part: ItemData = ItemDatabase.get_item(&"computer_part")
	slot_nine.set_item(computer_part, 50)
	
	var slot_one: ItemSlot = slot_grid.get_child(1) as ItemSlot
	var axe: ItemData = ItemDatabase.get_item(&"axe")
	slot_one.set_item(axe)
	
func _input(event: InputEvent) -> void:
	if not event is InputEventMouseButton:
		return
	
	var mb := event as InputEventMouseButton
	if mb.button_index == MOUSE_BUTTON_RIGHT and mb.pressed:
		if InventoryManager.held_item != null:
			InventoryManager.cancel_pickup()
