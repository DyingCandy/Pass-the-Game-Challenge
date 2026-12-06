extends Node2D

@onready var enemy_scene : PackedScene = preload("res://Scenes/Entiites/enemy.tscn")
@onready var player: CharacterBody2D = $"../Player"

@export var min_spawn_radius : float = 200
@export var max_spawn_radius : float = 500



func spawn_enemy():
	var angle = randf_range(0, TAU)
	var radius = randf_range(min_spawn_radius, max_spawn_radius)
	var offset = Vector2.RIGHT.rotated(angle) * radius
	
	var enemy = enemy_scene.instantiate()
	enemy.global_position = player.global_position + offset
	enemy.target = player
	add_child(enemy)



func _on_spawn_timer_timeout() -> void:
	spawn_enemy()
	print("spawned")
