extends State
class_name JumpState

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"
var current_animation: String = "jump"

func enter(params := {}):
	var character: CharacterBody2D = get_parent().get_parent()
	character.velocity.y = character.JUMP_VELOCITY
	current_animation = "jump"

func update(delta: float):
	animated_sprite_2d.play(current_animation)

func physics_update(delta: float):
	var character: CharacterBody2D = get_parent().get_parent()
	
	# apply gravity
	character.velocity.y += character.GRAVITY * delta
	if character.velocity.y > 0:
		state_machine.change_state("jumptofallstate")
	
	# handle horizontal movement
	var direction = Input.get_axis("move_left", "move_right")
	character.velocity.x = direction * character.RUN_SPEED
	
	character.move_and_slide()
	
	if character.is_on_floor():
		if direction != 0:
			state_machine.change_state("runstate")
			return
		else:
			state_machine.change_state("idlestate")
			return
		# hop jump ou cortar a velocidade do pulo pra pular só um teco
	if !Input.is_action_pressed("a_btn"):
		if character.velocity.y < 0:
			character.velocity.y /= 4
	elif Input.is_action_just_pressed("b_btn"):
		state_machine.change_state("hsattackairstate")
		print('b_btn pressed')
	
	if direction != 0:
		current_animation = "jump_side"

#func handle_input(event: InputEvent):
	#var character: CharacterBody2D = get_parent().get_parent()
	#
	## hop jump ou cortar a velocidade do pulo pra pular só um teco
	#if !Input.is_action_pressed("a_btn"):
		#if character.velocity.y < 0:
			#character.velocity.y /= 4
	#elif Input.is_action_just_pressed("b_btn"):
		#state_machine.change_state("hsattackairstate")
	#
	#var direction = Input.get_axis("move_left", "move_right")
	#if direction != 0:
		#current_animation = "jump_side"


func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "jump" or animated_sprite_2d.animation == "jump_side":
		animated_sprite_2d.set_frame(1)
