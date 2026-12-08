extends Node
class_name HealthComponent

signal health_changed(health: float, maxHealth: float)
signal die

@export var maxHealth : float = 12.0
var health : float

func _ready() -> void:
	health = maxHealth


func takeDamage(amount : float) -> void:
	if amount <= 0:
		return
	
	health = clampf(health - amount, 0, maxHealth)
	health_changed.emit(health, maxHealth)
	if health <= 0:
		die.emit()
