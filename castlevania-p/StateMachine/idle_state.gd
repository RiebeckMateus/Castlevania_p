extends State
class_name IdleState

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"

func enter(params := {}):
	#print('Entering idle state')
	#var sprite = state_machine.owner.get_node("AnimatedSprite2D")
	pass

func update(delta: float):
	animated_sprite_2d.play("idle")

#func handle_input(event: InputEvent):
	#if Input.is_action_pressed("move_left"):
		#if animated_sprite_2d.flip_h:  # Já está virado para esquerda
			#state_machine.change_state("startrunstate")
		#else:  # Precisa virar
			#animated_sprite_2d.flip_h = true
			#state_machine.change_state("turningstate")
			#
	#elif Input.is_action_pressed("move_right"):
		#if not animated_sprite_2d.flip_h:  # Já está virado para direita
			#state_machine.change_state("startrunstate")
		#else:  # Precisa virar
			#animated_sprite_2d.flip_h = false
			#state_machine.change_state("turningstate")
			#
	#elif Input.is_action_just_pressed("a_btn"):
		#state_machine.change_state("jumpstate")
		#
	#elif Input.is_action_just_pressed("b_btn"):  # Use just_pressed para evitar repetição
		#state_machine.change_state("hsattackstate")

func physics_update(delta: float):
	var character: CharacterBody2D = get_parent().get_parent()
	
	if !character.is_on_floor():
		state_machine.change_state("jumptofallstate")
		return
		
	if Input.is_action_pressed("move_left"):
		if animated_sprite_2d.flip_h:  # Já está virado para esquerda
			state_machine.change_state("startrunstate")
		else:  # Precisa virar
			animated_sprite_2d.flip_h = true
			state_machine.change_state("turningstate")
			
	elif Input.is_action_pressed("move_right"):
		if not animated_sprite_2d.flip_h:  # Já está virado para direita
			state_machine.change_state("startrunstate")
		else:  # Precisa virar
			animated_sprite_2d.flip_h = false
			state_machine.change_state("turningstate")
	
	elif Input.is_action_pressed("move_down"):
		state_machine.change_state("duckstate")
			
	elif Input.is_action_just_pressed("a_btn"):
		state_machine.change_state("jumpstate")
		print('jump_button pressed')
		
	elif Input.is_action_just_pressed("b_btn"):  # Use just_pressed para evitar repetição
		state_machine.change_state("hsattackstate")
