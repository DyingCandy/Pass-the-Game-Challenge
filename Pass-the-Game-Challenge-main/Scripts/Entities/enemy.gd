extends CharacterBody2D

@export var speed : int = 300
var target : CharacterBody2D
@onready var health_component: HealthComponent = $"Health Component"
@export var damageAmmount : float


func _ready() -> void:
	health_component.die.connect(on_death)

func _physics_process(delta: float) -> void:
	
	var direction = global_position.direction_to(target.global_position)
	velocity = direction * speed
	move_and_slide()
	

func hit(damage_amount: float) -> void:
	health_component.takeDamage(damage_amount)

func on_death():
	queue_free()


func _on_damage_area_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("player"): target.hit(damageAmmount)
