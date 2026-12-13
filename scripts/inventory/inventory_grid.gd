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
