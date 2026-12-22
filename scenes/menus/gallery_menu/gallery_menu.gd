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

const CATEGORY_DETAILS: Dictionary = {
	"TANKS": "Category: Tank\nRole: Player\nStatus: Coming Soon",
	"ENEMIES": "Category: Enemy\nRole: Opponent\nStatus: Coming Soon",
	"UPGRADES": "Category: Upgrade\nType: Equipment\nStatus: Coming Soon",
}

@onready var gallery_grid: GridContainer = %GalleryGrid
@onready var details_window: GalleryContentDetailsWindow = (
	get_node("GalleryContentDetailsWindow") as GalleryContentDetailsWindow
)

var card_name_labels: Array[Label] = []
var current_category: String = "TANKS"


func _ready() -> void:
	for gallery_card: Node in gallery_grid.get_children():
		var card_name: Label = gallery_card.get_node("MarginContainer/CardContent/CardName") as Label
		card_name_labels.append(card_name)
		var card_button: Button = gallery_card.get_node("CardButton") as Button
		card_button.pressed.connect(_on_gallery_card_pressed.bind(gallery_card))
	_select_category("TANKS")


func _on_tanks_button_pressed() -> void:
	_select_category("TANKS")


func _on_enemies_button_pressed() -> void:
	_select_category("ENEMIES")


func _on_upgrades_button_pressed() -> void:
	_select_category("UPGRADES")


func _select_category(category: String) -> void:
	current_category = category
	var names: Array = CATEGORY_CARD_NAMES[category]
	for index: int in range(card_name_labels.size()):
		card_name_labels[index].text = names[index]


func _on_gallery_card_pressed(gallery_card: Node) -> void:
	var card_name: Label = gallery_card.get_node("MarginContainer/CardContent/CardName") as Label
	var card_image: TextureRect = (
		gallery_card.get_node("MarginContainer/CardContent/CardImage") as TextureRect
	)
	var description: String = (
		"%s is part of the %s gallery. More information will be added soon."
		% [card_name.text, current_category.to_lower()]
	)
	var category_details: String = str(CATEGORY_DETAILS[current_category])
	details_window.open_content(
		card_name.text,
		card_image.texture,
		category_details,
		description
	)
