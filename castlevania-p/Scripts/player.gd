extends CharacterBody2D

@export var RUN_SPEED = 125
@export var PRE_RUN_SPEED = 90
@export var JUMP_VELOCITY = -300.0
@export var GRAVITY = 580
var heavy_sword: Node2D

func _ready():
	var sword_scene = preload("res://base_heavy_sword.tscn")
	heavy_sword = sword_scene.instantiate()
	add_child(heavy_sword)
	heavy_sword.visible = false  # aparece só na hora do ataque
