class_name DragGhost
extends CanvasLayer

@onready var drag_icon: TextureRect = $DragIcon

func _process(_delta: float) -> void:
	if InventoryManager.held_item != null:
		drag_icon.texture = InventoryManager.held_item.icon
		drag_icon.visible =  true
		drag_icon.global_position = get_viewport().get_mouse_position() - Vector2(48.0, 48.0)
	else: 
		drag_icon.visible = false
