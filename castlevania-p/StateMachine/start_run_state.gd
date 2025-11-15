extends State
class_name  StartRunState

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"

func enter(params := {}):
	#print("Acessando o começo da corrida")
	pass

func physics_update(delta: float):
	var character: CharacterBody2D = get_parent().get_parent()
	var direction = Input.get_axis("move_left", "move_right")
	
	if direction == 0:
		state_machine.change_state("stoprunstate")
	
	character.velocity.x = direction * character.PRE_RUN_SPEED
	character.move_and_slide()
	
	# se não tiver chão, vai cair
	if !character.is_on_floor():
		state_machine.change_state("jumptofallstate")
		return
	
	if Input.is_action_just_pressed("a_btn"):
		state_machine.change_state("jumpstate")
	elif Input.is_action_just_pressed("b_btn"):
		state_machine.change_state("hsattackstate")

func update(delta: float):
	animated_sprite_2d.play("start_run")
	var direction = Input.get_axis("move_left", "move_right")
	if direction:
		animated_sprite_2d.flip_h = direction < 0

#func handle_input(event: InputEvent):
	#
	#if Input.is_action_just_pressed("a_btn"):
		#state_machine.change_state("jumpstate")
	#elif Input.is_action_just_pressed("b_btn"):
		#state_machine.change_state("hsattackstate")

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "start_run":
		state_machine.change_state("runstate")
