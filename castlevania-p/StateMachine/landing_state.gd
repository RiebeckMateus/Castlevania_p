extends State
class_name LandingState

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"

func enter(params := {}):
	#print('Acessando o landing state')
	#var sprite = state_machine.owner.get_node("AnimatedSprite2D")
	pass

func update(delta: float):
	animated_sprite_2d.play("landing")

func physics_update(delta: float):
	var character: CharacterBody2D = get_parent().get_parent()
	
	if !character.is_on_floor():
		state_machine.change_state("jumptofallstate")
		return
		
	if Input.is_action_just_pressed("move_left") or Input.is_action_just_pressed("move_right"):
		state_machine.change_state("startrunstate")

	elif Input.is_action_pressed("move_down"):
		state_machine.change_state("duckstate")

	elif Input.is_action_just_pressed("a_btn"):
		state_machine.change_state("jumpstate")
	elif Input.is_action_just_pressed("b_btn"):  # Use just_pressed para evitar repetição
		state_machine.change_state("hsattackstate")


func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "landing":
		state_machine.change_state("idlestate")
