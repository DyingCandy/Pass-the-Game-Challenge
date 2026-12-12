extends Node2D

@onready var innerRect: ColorRect = $ColorRect/ColorRect2
@onready var timer: Timer = $Timer

var player : CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var scale = 1 - timer.time_left
	innerRect.scale = Vector2(scale,scale)
	


func _on_timer_timeout() -> void:
	$"..".spawn_explotion_at(global_position)
	queue_free()
