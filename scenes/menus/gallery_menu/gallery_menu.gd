extends Control

const CATEGORY_CARD_NAMES: Dictionary = {
	"TANKS": ["TANK 01", "TANK 02", "TANK 03", "TANK 04", "TANK 05", "TANK 06"],
	"ENEMIES": ["ENEMY 01", "ENEMY 02", "ENEMY 03", "ENEMY 04", "ENEMY 05", "ENEMY 06"],
	"UPGRADES": [
		"UPGRADE 01",
		"UPGRADE 02",
		"UPGRADE 03",
		"UPGRADE 04",
		"UPGRADE 05",
		"UPGRADE 06",
	],
}

@onready var gallery_grid: GridContainer = %GalleryGrid

var card_name_labels: Array[Label] = []


func _ready() -> void:
	for gallery_card: Node in gallery_grid.get_children():
		var card_name: Label = gallery_card.get_node("MarginContainer/CardContent/CardName") as Label
		card_name_labels.append(card_name)
	_select_category("TANKS")


func _on_tanks_button_pressed() -> void:
	_select_category("TANKS")


func _on_enemies_button_pressed() -> void:
	_select_category("ENEMIES")


func _on_upgrades_button_pressed() -> void:
	_select_category("UPGRADES")


func _select_category(category: String) -> void:
	var names: Array = CATEGORY_CARD_NAMES[category]
	for index: int in range(card_name_labels.size()):
		card_name_labels[index].text = names[index]
