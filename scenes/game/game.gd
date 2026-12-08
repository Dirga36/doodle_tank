extends Node

const PLAYER_START_POSITION: Vector2 = Vector2(2048, 2048)

@onready var player_container: Node2D = $WorldContainer/Player
@onready var goal_manager: Node = $GoalManager


func _ready() -> void:
	var player: TankBase = GameState.selected_tank_scene.instantiate() as TankBase
	assert(player != null, "Selected tank scene must inherit TankBase.")
	player.position = PLAYER_START_POSITION
	player_container.add_child(player)
	player.player_died.connect(Callable(goal_manager, "_on_player_died"))
