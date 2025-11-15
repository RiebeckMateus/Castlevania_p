extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var character: CharacterBody2D = get_parent()
	var state_machine = character.get_node("StateMachine")  # Ajuste o nome conforme sua cena
	var sprite: AnimatedSprite2D = character.get_node("AnimatedSprite2D")
	
	if state_machine and state_machine.current_state:
		# Mostra o nome do estado atual
		text = state_machine.current_state.name + "-" + str(character.velocity.x) + "\nFrame: " + str(sprite.frame) + "\nSpeedScale: " + str(sprite.speed_scale)
