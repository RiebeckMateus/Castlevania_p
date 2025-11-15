extends Camera2D

@onready var player: Node2D = $"../Base".get_child(0)

# config camera
var smooth_speed : float = 5
var zoom_level: Vector2 = Vector2(1,1)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	make_current()
	
	# config
	#smoothing_enable = true
	#smoothing_speed = smooth_speed
	#zoom

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player:
		# Segue a posição do player com suavidade
		global_position = global_position.lerp(player.global_position, smooth_speed * delta)
