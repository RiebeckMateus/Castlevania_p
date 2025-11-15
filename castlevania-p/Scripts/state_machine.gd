extends Node
class_name StateMachine

@export var initial_state: State
var current_state: State
var states: Dictionary = {}
var input_buffer : Dictionary = {}
var buffer_time : float = 0.10

func _ready() -> void:
	# registra todos states do nós filhos
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.state_machine = self

	# state inicial
	if initial_state:
		change_state(initial_state.name.to_lower())

func _process(delta: float) -> void:
	var keys = input_buffer.keys()
	for key in keys:
		input_buffer[key] -= delta
		if input_buffer[key] <= 0:
			input_buffer.erase(key)
	
	if current_state:
		current_state.update(delta)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)

func _input(event: InputEvent) -> void:
	# buffer
	if event.is_action_pressed("b_btn"):
		buffer_input("attack")
	if event.is_action_pressed("a_btn"):
		buffer_input("jump")
	
	if current_state:
		current_state.handle_input(event)

func change_state(new_state_name: String, params := {}) -> void:
	if not states.has(new_state_name.to_lower()):
		push_error("State '" + new_state_name + "' não encontrado!")
		return
	
	if current_state:
		current_state.exit()

	current_state = states.get(new_state_name.to_lower())
	current_state.enter(params)  # <<< agora envia

func buffer_input(action: String) -> void:
	input_buffer[action] = buffer_time

func has_buffer(action: String) -> bool:
	return input_buffer.has(action)

func consume_buffer(action: String) -> void:
	input_buffer.erase(action)
