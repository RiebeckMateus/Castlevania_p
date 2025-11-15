extends State
class_name DuckState

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"

func enter(params := {}):
	animated_sprite_2d.play("ducking")
	if params.has("start_frame"):
		animated_sprite_2d.frame = params.start_frame

func update(delta: float):
	animated_sprite_2d.play("ducking")
	
	if not Input.is_action_pressed("move_down") and animated_sprite_2d.frame <13:
		animated_sprite_2d.frame = 13
	
	if animated_sprite_2d.frame == 12 and Input.is_action_pressed("move_down"):
		animated_sprite_2d.speed_scale = 0
	elif not Input.is_action_pressed("move_down"):
		animated_sprite_2d.speed_scale = 1

func physics_update(delta: float):
	var character: CharacterBody2D = get_parent().get_parent()
	
	if !character.is_on_floor():
		state_machine.change_state("jumptofallstate")
		return
		
	if Input.is_action_pressed("move_left"):
		if not animated_sprite_2d.flip_h:  # Já está virado para esquerda
			animated_sprite_2d.flip_h = true
			
	elif Input.is_action_pressed("move_right"):
		if animated_sprite_2d.flip_h:  # Já está virado para direita
			animated_sprite_2d.flip_h = false
			
	#elif Input.is_action_just_pressed("b_btn"):  # Use just_pressed para evitar repetição
		#state_machine.change_state("hsattackstate")

	elif Input.is_action_just_pressed("a_btn"):  # Use just_pressed para evitar repetição
		animated_sprite_2d.speed_scale = 1
		state_machine.change_state("slidestate")

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "ducking":
		state_machine.change_state("idlestate")
