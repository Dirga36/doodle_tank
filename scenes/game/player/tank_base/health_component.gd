extends Node
## Tracks the player's health and drives the HUD bar, hurt sound and camera shake.

signal player_health_is_zero

const NORMAL_COLOR: Color = Color("1cc93d") # Green
const LOW_COLOR: Color = Color("dc000b") # Red

@export var low_health_threshold: float = 1.0
@export var invulnerability_duration: float = 1.0

var stats: BaseStats = preload("res://resources/base_stats.tres")

var max_health: float
var current_health: float
var is_invulnerable: bool = false

@onready var tank: TankBase = get_parent() as TankBase
@onready var player_health_bar: ProgressBar = %PlayerHealthBar
@onready var phantom_camera_noise_emitter_2d: PhantomCameraNoiseEmitter2D = %PhantomCameraNoiseEmitter2D
@onready var hit_sound: AudioStreamPlayer2D = %HitSound


func _ready() -> void:
	max_health = stats.max_health * tank.modifiers.max_health_multiplier
	current_health = max_health
	if player_health_bar:
		player_health_bar.max_value = max_health
		player_health_bar.value = current_health


## Applies incoming damage, ignoring it while invulnerable.
func take_damage(amount: float) -> void:
	# Ignore damage while invulnerable.
	if is_invulnerable:
		return

	var final_damage: float = max(0.0, amount * (1.0 - tank.modifiers.defense_multiplier))
	current_health -= final_damage
	phantom_camera_noise_emitter_2d.emit()
	current_health = clamp(current_health, 0, max_health)
	_update_player_health_bar()
	hit_sound.play()

	if current_health <= 0:
		_health_is_zero()
	else:
		_start_invulnerability()


func _start_invulnerability() -> void:
	# Wait for the specified duration before making the player vulnerable again.
	await get_tree().create_timer(invulnerability_duration).timeout


func _update_player_health_bar() -> void:
	if player_health_bar:
		player_health_bar.value = current_health

	# Get the StyleBoxFlat from the fill style override.
	var style_box: StyleBoxFlat = player_health_bar.get_theme_stylebox("fill") as StyleBoxFlat
	if style_box == null:
		return

	if current_health <= low_health_threshold:
		style_box.bg_color = LOW_COLOR
	else:
		style_box.bg_color = NORMAL_COLOR


func _health_is_zero() -> void:
	player_health_is_zero.emit()
