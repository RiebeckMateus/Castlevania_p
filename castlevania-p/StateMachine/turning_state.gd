extends State
class_name TurningState

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"

func enter(params := {}):
	#print('Entering turning state')
	#var sprite = state_machine.owner.get_node("AnimatedSprite2D")
	pass

func update(delta: float):
	animated_sprite_2d.play("turning")

func physics_update(delta: float):
	var character: CharacterBody2D = get_parent().get_parent()
	var direction = Input.get_axis("move_left", "move_right")
	
	if direction == 0:
		state_machine.change_state("stoprunstate")
	
	var side: int
	if animated_sprite_2d.flip_h:
		side = -1
	else:
		side = 1
	
	if !character.is_on_floor():
		state_machine.change_state("jumptofallstate")
	
	character.velocity.x = (character.PRE_RUN_SPEED - 25) * side
	character.move_and_slide()

	if Input.is_action_just_pressed("a_btn"):
		state_machine.change_state("jumpstate")
	elif Input.is_action_just_pressed("b_btn"):  # Use just_pressed para evitar repetição
		state_machine.change_state("hsattackstate")

func _on_animated_sprite_2d_animation_finished() -> void:
	var direction = Input.get_axis("move_left", "move_right")
	if animated_sprite_2d.animation == "turning":
		if direction:
			state_machine.change_state('runstate')
		else:
			state_machine.change_state('idlestate')
