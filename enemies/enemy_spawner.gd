extends Node2D

@export var enemy_scene: PackedScene
@export var spawn_radius := 700.0
@export var spawn_speedup := 0.97
@export var min_spawn_time := 0.2
@onready var timer: Timer = $Timer
var player: Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")


func _on_timer_timeout() -> void:
	if player == null:
		return
	var enemy: Node2D = enemy_scene.instantiate()
	add_child(enemy)
	enemy.global_position = player.global_position + Vector2.RIGHT.rotated(randf() * TAU) * spawn_radius
	enemy.reset_physics_interpolation()
	timer.wait_time = max(timer.wait_time * spawn_speedup, min_spawn_time)
