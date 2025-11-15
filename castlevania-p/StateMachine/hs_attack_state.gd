extends State
class_name HSAttackState

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"
@onready var heavy_sword_scene = preload("res://base_heavy_sword.tscn")
var heavy_sword_instance: Node2D

func enter(params := {}):
	print(params)
	
	var create_sword_param = params.get("create_sword", true)
	
	if create_sword_param:
		equip_heavy_sword()

	animated_sprite_2d.play("hs_attack")
	
	if params.has("start_frame"):
		animated_sprite_2d.frame = params.start_frame

func update(delta: float):
	animated_sprite_2d.play("hs_attack")

func physics_update(delta: float):
	var character: CharacterBody2D = get_parent().get_parent()
	
	if !character.is_on_floor():
		state_machine.change_state("jumptofallstate")

func equip_heavy_sword():
	# Instancia a espada
	heavy_sword_instance = heavy_sword_scene.instantiate()
	heavy_sword_instance.is_air_attack = false
	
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
	if animated_sprite_2d.animation == "hs_attack":
		state_machine.change_state("idlestate")
