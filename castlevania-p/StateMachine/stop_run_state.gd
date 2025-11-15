extends State
class_name StopRunState

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"
var deceleration: float = 4000.0  # Taxa de desaceleração
var initial_speed: float = 0.0

func enter(params := {}):
	var character: CharacterBody2D = get_parent().get_parent()
	initial_speed = character.velocity.x  # Guarda a velocidade inicial

func physics_update(delta: float):
	var character: CharacterBody2D = get_parent().get_parent()
	#var direction = Input.get_axis("move_left", "move_right")
	
	var side: int
	if animated_sprite_2d.flip_h:
		side = -1
	else:
		side = 1
	
	# Aplica desaceleração gradual
	#character.velocity.x = move_toward(character.PRE_RUN_SPEED * side, 0, deceleration * delta)
	
	#character.move_and_slide()
	
	# se não tiver chão, vai cair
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
		
	elif Input.is_action_pressed("a_btn"):
		state_machine.change_state("jumpstate")
	elif Input.is_action_just_pressed("b_btn"):  # Use just_pressed para evitar repetição
		state_machine.change_state("hsattackstate")

func update(delta: float):
	animated_sprite_2d.play("stop_run")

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
	#elif Input.is_action_pressed("a_btn"):
		#state_machine.change_state("jumpstate")
	#elif Input.is_action_just_pressed("b_btn"):  # Use just_pressed para evitar repetição
		#state_machine.change_state("hsattackstate")

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "stop_run":
		get_parent().get_parent().velocity.x = 0
		state_machine.change_state("idlestate")
