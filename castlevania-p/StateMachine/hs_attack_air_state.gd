extends State
class_name HSAttackAirState

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"
@onready var heavy_sword_scene = preload("res://base_heavy_sword.tscn")
var heavy_sword_instance: Node2D

func enter(params := {}):
	equip_heavy_sword()

func update(delta: float):
	animated_sprite_2d.play("hs_attack_air")

func physics_update(delta: float):
	var character: CharacterBody2D = get_parent().get_parent()
	
	if character.is_on_floor():
		if heavy_sword_instance:
			# Pega o frame atual da animação aérea
			var frame_air = heavy_sword_instance.animation_player.current_animation_position * heavy_sword_instance.animation_player.current_animation_length
			heavy_sword_instance.set_attack_to_ground(frame_air)

		state_machine.change_state("hsattackstate", {
			"start_frame": animated_sprite_2d.frame,
			"create_sword": false
		})
		return
	
		# handle horizontal movement
	var direction = Input.get_axis("move_left", "move_right")
	character.velocity.x = direction * character.RUN_SPEED
	
	character.velocity.y += character.GRAVITY * delta
	#if character.velocity.y > 0:
		#state_machine.change_state("jumptofallstate")
	
	if !Input.is_action_pressed("a_btn"):
		if character.velocity.y < 0:
			character.velocity.y /= 4
	
	character.move_and_slide()

func equip_heavy_sword():
	# Instancia a espada
	heavy_sword_instance = heavy_sword_scene.instantiate()
	heavy_sword_instance.is_air_attack = true
	
	# Adiciona a espada como filha do personagem
	var character: CharacterBody2D = get_parent().get_parent()
	character.add_child(heavy_sword_instance)
	
	# Posiciona a espada (ajuste conforme necessário)
	heavy_sword_instance.global_position = character.global_position
	
	if animated_sprite_2d.flip_h:
		heavy_sword_instance.scale.x = -1  # Espelha horizontalmente
	else:
		heavy_sword_instance.scale.x = 1   # Escala normal
	# Muda para estado de ataque
	#state_machine.change_state("attackstate")

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "hs_attack_air":
		state_machine.change_state("jumptofallstate")
