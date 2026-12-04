extends CharacterBody2D

@export var speed := 150.00
@export var max_health := 30.0
@onready var sprite: Sprite2D = $Sprite2D 

var player: Node2D

var health: float

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	health = max_health


func _physics_process(_delta: float) -> void:
	if player == null:
		return
	var direction := (player.global_position - global_position).normalized()
	velocity = direction * speed
	move_and_slide()
	if direction.x < 0:
		sprite.flip_h = true
	elif direction.x > 0:
		sprite.flip_h = false

func take_damage(amount: float) -> void:
	health -= amount
	if health <= 0:
		queue_free()
