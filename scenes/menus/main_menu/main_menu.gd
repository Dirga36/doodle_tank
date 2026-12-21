extends MainMenu
## Main menu extension that adds options.

## The scene to open when a player clicks the 'Play' button.
@export var tank_select_packed_scene: PackedScene
## The scene to open when a player clicks the 'Armory' button.
@export var armory_packed_scene: PackedScene
## The scene to open when a player clicks the 'Gallery' button.
@export var gallery_packed_scene: PackedScene


func _ready() -> void:
	super._ready()


func load_game_scene() -> void:
	GameState.play_game()
	super.load_game_scene()


func _on_play_game_button_pressed() -> void:
	_open_sub_menu(tank_select_packed_scene)


func _on_armory_button_pressed() -> void:
	_open_sub_menu(armory_packed_scene)


func _on_gallery_button_pressed() -> void:
	_open_sub_menu(gallery_packed_scene)


func _open_sub_menu(menu: PackedScene) -> Node:
	sub_menu = menu.instantiate()
	add_child(sub_menu)
	sub_menu.hidden.connect(_close_sub_menu, CONNECT_ONE_SHOT)
	sub_menu_opened.emit()
	return sub_menu


func _close_sub_menu() -> void:
	if sub_menu == null:
		return
	sub_menu.queue_free()
	sub_menu = null
	sub_menu_closed.emit()
