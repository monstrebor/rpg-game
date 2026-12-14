class_name ItemData
extends Resource


enum Category { WEAPON, ARMOR, CONSUMABLE, MATERIAL, MISC }

@export var id: StringName = &""
@export var display_name: String = ""
@export_multiline var description: String = ""
@export var icon: Texture2D
@export var category: Category = Category.MISC
@export var max_stack_size: int = 1 
