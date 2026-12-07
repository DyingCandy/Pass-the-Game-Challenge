extends Node2D

@export var dammageAmount : float

var player : CharacterBody2D
@export var radius : float

func _on_explotion_timer_timeout() -> void:
	if global_position.distance_to(player.global_position) < radius:
		player.hit(dammageAmount)
	queue_free()
