class_name TankBase
extends CharacterBody2D
## The player-controlled tank. Owns its health and movement managers.

signal player_died

@export var modifiers: TankModifiers

@onready var health_component: Node = $HealthComponent
@onready var movement_component: Node = $MovementComponent


func _ready() -> void:
	assert(modifiers != null, "Tank scene must assign TankModifiers.")
	Global.player = self


## Applies incoming damage through the health manager.
func take_damage(amount: int) -> void:
	health_component.take_damage(amount)


func _on_health_component_player_health_is_zero() -> void:
	player_died.emit()
	queue_free()
