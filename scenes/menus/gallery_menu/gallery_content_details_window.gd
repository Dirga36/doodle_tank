class_name GalleryContentDetailsWindow
extends Control

signal closed

const DEFAULT_PREVIEW: Texture2D = preload("res://scenes/menus/tank_select_menu/ComingSoonTank.png")

@export var content_name: String = "TANK 01"
@export var preview_image: Texture2D = DEFAULT_PREVIEW
@export_multiline var details_text: String = "Details about this gallery item."
@export_multiline var description_text: String = "A longer description of this gallery item."

@onready var content_name_label: Label = %ContentName
@onready var preview_texture: TextureRect = %PreviewImage
@onready var details_edit: TextEdit = %DetailsText
@onready var description_edit: TextEdit = %DescriptionText


func _ready() -> void:
	_refresh_content()


func open_content(
	item_name: String,
	image: Texture2D,
	details: String,
	description: String
) -> void:
	content_name = item_name
	preview_image = image
	details_text = details
	description_text = description
	_refresh_content()
	show()


func close() -> void:
	hide()
	closed.emit()


func _refresh_content() -> void:
	if not is_node_ready():
		return
	content_name_label.text = content_name
	preview_texture.texture = preview_image
	details_edit.text = details_text
	description_edit.text = description_text


func _on_close_button_pressed() -> void:
	close()
