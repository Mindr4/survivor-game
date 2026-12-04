extends CharacterBody2D

@export var speed := 300.0
@export var max_health := 100.0
@export var damage_per_second := 20.0
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hurtbox:  Area2D = $HurtBox
@onready var health_bar: ProgressBar = $ProgressBar


var health: float

func _ready() -> void:
	health = max_health
	health_bar.max_value = max_health
	health_bar.value = health


func _physics_process(delta: float) -> void:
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
	
	var touching_enemies := hurtbox.get_overlapping_bodies().size()
	if touching_enemies > 0:
		health -=  damage_per_second * touching_enemies * delta 
		health_bar.value = health
	if health <= 0:
		get_tree().reload_current_scene()
 
