class_name ItemSlot
extends PanelContainer

@onready var icon: TextureRect = $MarginContainer/Icon
@onready var quantity_label: Label = $MarginContainer/QuantityLabel

var item_data: ItemData = null
var quantity: int = 0
var _default_style: StyleBoxFlat

func _ready() -> void:
	_default_style = get_theme_stylebox("panel").duplicate()
	
	
func refresh() -> void:
	if item_data == null:
		icon.texture = null
		quantity_label.visible = false
		quantity_label.text = ""
		return
		
	icon.texture = item_data.icon
	quantity_label.visible = true
	quantity_label.text = str(quantity) if quantity > 1 else ""
		
func set_item(data: ItemData, qty: int = 1) -> void:
	item_data = data
	quantity = qty
	refresh()
	
func _gui_input(event: InputEvent) -> void:
	if not event is InputEventMouseButton:
		return
		
	var mb := event as InputEventMouseButton
	if mb.button_index == MOUSE_BUTTON_LEFT and mb.pressed:
		if InventoryManager.held_item == null:
			InventoryManager.pickup(self)
