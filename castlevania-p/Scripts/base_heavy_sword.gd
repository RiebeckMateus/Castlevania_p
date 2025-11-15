extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var damage: int = 10
var hit_targets: Array = []
var is_air_attack := true  # <- parâmetro vindo do personagem

func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_air_attack:
		animation_player.play("attack_air")
	else:
		animation_player.play("attack")

func set_attack_to_ground(start_frame: int) -> void:
	if is_air_attack:
		is_air_attack = false
		animation_player.play("attack")
		animation_player.seek(start_frame / animation_player.current_animation_length, true)

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()

func _on_hitbox_body_entered(body: Node2D) -> void:
	var hitted_body = body.get_parent()

	# Evita acertar o mesmo alvo duas vezes
	if hitted_body in hit_targets:
		return
	hit_targets.append(hitted_body)
	
	print("Corpo atingido: ", hitted_body.name)
	
	# Verifica se o corpo tem componente de vida
	if hitted_body.has_node("HealthComponent"):
		var health_component = hitted_body.get_node("HealthComponent")
		health_component.take_damage(damage)
		print("Vida atual: ", health_component.current_health)
		
	elif hitted_body.get_parent().has_node("HealthComponent"):
		var health_component = hitted_body.get_parent().get_node("HealthComponent")
		health_component.take_damage(damage)
		print("Vida atual (pai): ", health_component.current_health)
	else:
		print("Corpo não tem HealthComponent: ", hitted_body.name)
