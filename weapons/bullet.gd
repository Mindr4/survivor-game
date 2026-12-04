extends Area2D

@export var speed := 600.0
@export var damage := 10.0
var direction := Vector2.RIGHT


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += direction * speed * delta



func body_entered(body) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage)
	queue_free()


func screen_exited() -> void:
	queue_free()
