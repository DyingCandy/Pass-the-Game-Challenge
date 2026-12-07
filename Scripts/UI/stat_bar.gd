extends Control

@onready var player: CharacterBody2D = $"../.."
@onready var health : Node = $"../../Health Component"

var adrenalinAmount : float = 0
@onready var healthBar    : HSlider = $health
@onready var adrenalinBar : HSlider = $adrenalin
@onready var eleventhNumber: Label = $"health/11"

func _process(delta: float) -> void:
	if health.health > 1: healthBar.value = health.health - 1
	else:
		healthBar.value = 0.25
		adrenalinBar.size.x = 660
	eleventhNumber.visible = health.health <= 1
	
	adrenalinAmount = 12 - health.health
	adrenalinBar.value = adrenalinAmount
