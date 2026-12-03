extends CharacterBody2D

@export var speed := 300.0
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if direction.x < 0:
		sprite.flip_h = true
	elif direction.x > 0:
		sprite.flip_h = false

	if direction == Vector2.ZERO:
		sprite.play("idle")
	else:
		sprite.play("run")
	velocity = direction * speed
	move_and_slide()
 
