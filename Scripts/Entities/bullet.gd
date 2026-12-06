extends RigidBody2D





func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		return
	if body.has_method("hit"):
		body.hit(1)
	queue_free()
	print("shot success")
