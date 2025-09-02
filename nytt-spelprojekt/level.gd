extends Node2D


@onready var enemy = $Enemy
@onready var player = $Player


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemy.player = player
