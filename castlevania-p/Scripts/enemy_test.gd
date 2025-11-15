extends CharacterBody2D

@onready var health_component: Node = $"../HealthComponent"

#func _ready():
	#health_component.health_changed.connect(_on_health_changed)
	#health_component.health_depleted.connect(_on_health_depleted)

#func _on_health_changed(old_health: int, new_health: int):
	#print("Inimigo vida: ", new_health)
	## Efeitos de dano no inimigo

func _process(delta: float) -> void:
	if health_component.current_health == 0:
		queue_free()
