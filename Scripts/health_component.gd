extends Node
class_name HealthComponent

signal health_changed(health: int, maxHealth: int)
signal die

@export var maxHealth : int = 3
var health : int

func _ready() -> void:
	health = maxHealth


func takeDamage(amount : int) -> void:
	if amount <= 0:
		return
	
	health = clampf(health - amount, 0, maxHealth)
	health_changed.emit(health, maxHealth)
	print("health" + str(health))
	if health <= 0:
		die.emit()
