extends State
class_name SlideState

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"

@export var friction_force: float = 200

func enter(_params := {}):
	#print('Entering idle state')
	#var sprite = state_machine.owner.get_node("AnimatedSprite2D")
	pass

func update(_delta: float):
	animated_sprite_2d.play("sliding")

func physics_update(_delta: float):
	var character: CharacterBody2D = get_parent().get_parent()
	var side = -1 if animated_sprite_2d.flip_h else 1
	
	if animated_sprite_2d.frame < 2:
		character.velocity.x = side * 300
	
	if character.velocity.x != 0:
		character.velocity.x = move_toward(character.velocity.x, 0, _delta * friction_force)
		if animated_sprite_2d.frame > 5:
			animated_sprite_2d.frame = 4
	
	if character.velocity.x == abs(50):
		character.velocity.x = 0
		animated_sprite_2d.frame = 6
	
	
	character.move_and_slide()
	
	#elif Input.is_action_just_pressed("b_btn"):  # Use just_pressed para evitar repetição
		#state_machine.change_state("hsattackstate")

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "sliding":
		state_machine.change_state(
			"duckstate"
			, {"start_frame": 9}
		)
		return
