extends Node2D

@onready var hitstop: Timer = $"enemy spawner/Hitstop"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func hitStop(time : float):
	if hitstop.is_stopped():
		Engine.time_scale = 0
		hitstop.start(time)


func _on_hitstop_timeout() -> void:
	Engine.time_scale = 1
