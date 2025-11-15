extends State
class_name JumpToFallState

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"

func enter(params := {}):
	#var character: CharacterBody2D = state_machine.get_parent()
	#character.velocity.y = JUMP_SPEED
	pass

func update(delta: float):
	animated_sprite_2d.play("jump_to_fall")

func physics_update(delta: float):
	var character: CharacterBody2D = get_parent().get_parent()
	
	# apply gravity
	character.velocity.y += character.GRAVITY * delta
	#if character.velocity.y > 0:
		#state_machine.change_state("jumptofallstate")
	
	# handle horizontal movement
	var direction = Input.get_axis("move_left", "move_right")
	character.velocity.x = direction * character.RUN_SPEED
	
	character.move_and_slide()
	
	if character.is_on_floor():
		if direction != 0:
			state_machine.change_state("runstate")
		else:
			state_machine.change_state("idlestate")
	
	if Input.is_action_just_pressed("b_btn"):
		state_machine.change_state("hsattackairstate")

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "jump_to_fall":
		state_machine.change_state("fallstate")
