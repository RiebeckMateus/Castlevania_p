extends Node

@export var max_health: int = 100
@export var current_health: int = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_health = max_health

func take_damage(amount: int) -> void:
	current_health = max(0, current_health - amount)
