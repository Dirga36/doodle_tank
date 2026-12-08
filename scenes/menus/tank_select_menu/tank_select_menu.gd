extends Control

const FV214_SCENE: PackedScene = preload(
	"res://scenes/game/player/tank_variants/fv214/fv214.tscn"
)
const T90_SCENE: PackedScene = preload(
	"res://scenes/game/player/tank_variants/t90/t90.tscn"
)
const GAME_SCENE_PATH: String = "res://scenes/game/game.tscn"


func _on_fv214_selected() -> void:
	_start_game_with_tank(FV214_SCENE)


func _on_t90_selected() -> void:
	_start_game_with_tank(T90_SCENE)


func _start_game_with_tank(tank_scene: PackedScene) -> void:
	GameState.selected_tank_scene = tank_scene
	GameState.play_game()
	SceneLoader.load_scene(GAME_SCENE_PATH)
