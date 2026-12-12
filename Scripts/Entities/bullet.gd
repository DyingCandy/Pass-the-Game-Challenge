extends RigidBody2D

@onready var player : CharacterBody2D
func _ready() -> void:
	linear_damp = 0
	linear_damp_mode = RigidBody2D.DAMP_MODE_REPLACE

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		return
	if body.has_method("hit"):
		body.hit(1)
		player.shakeScreen(30)
	queue_free()

func _process(delta: float) -> void:
	if linear_velocity.length() <= 10: queue_free()
