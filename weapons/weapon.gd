extends Node2D

@export var bullet_scene: PackedScene


func timeout() -> void:
	var bullet: Node2D = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
	bullet.reset_physics_interpolation()
