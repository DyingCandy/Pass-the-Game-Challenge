extends CharacterBody2D

@onready var statBar: Control = $"CanvasLayer/Stat bar"
@onready var health_component: HealthComponent = $"Health Component"
@onready var sprite: Sprite2D = $Sprite
@onready var shoot: AudioStreamPlayer2D = $AudioStreamPlayer2D

@export var baseSpeed : float = 400
var movementSpeed = 0
@export var acceleration: float = 8000
@export var decelration: float = 16000
@export var baseShootSpeed : float = 0.5

@export var bulletBaseSpeed : float = 1200
var bullet_speed = 0
var bullet_scene : PackedScene = preload("res://Scenes/Entiites/player/bullet.tscn")
var timeToShoot = 0.0
var shootTimer = 0.0

@export_group("adrenalin buff")
@export var speedBuff : float
@export var bulletSpeedBuff : float
@export var speed11buff : float
@export var bulletSpeed11buff : float = 1.7

@export var boost_duration: float = 1.0
@export var boost_multiplier: float = 1.8
@export var boost_cooldown: float = 3.0
var boost_time_left: float = 0.0
var boost_cooldown_left: float = 0.0

var shotgunTime = 0.0
var shotgunShotTimer = 0.0
var shotgunUsed = false

var testAdrenalinTime = 0.0
var testAdrenalinDuration = 3.0

func _ready() -> void:
	health_component.die.connect(on_death)

func _physics_process(delta):
	if Input.is_action_just_pressed("test11"):
		testAdrenalinTime = testAdrenalinDuration
	testAdrenalinTime = maxf(testAdrenalinTime - delta, 0.0)
	var adrenalin = statBar.adrenalinAmount
	if testAdrenalinTime > 0.0:
		adrenalin = 11.0
	adrenalinBuff(adrenalin)

	if adrenalin > 6:
		boost_time_left = 0.0
	elif Input.is_action_just_pressed("boost") and boost_time_left <= 0.0 and boost_cooldown_left <= 0.0:
		boost_time_left = boost_duration
		boost_cooldown_left = boost_cooldown
	boost_time_left = maxf(boost_time_left - delta, 0.0)
	boost_cooldown_left = maxf(boost_cooldown_left - delta, 0.0)

	if adrenalin >= 11 and shotgunUsed == false:
		shotgunUsed = true
		shotgunTime = 2.0
		shotgunShotTimer = 0.0
		shoot.play()

	if adrenalin < 11:
		shotgunUsed = false

	if shotgunTime > 0.0:
		shotgunTime = maxf(shotgunTime - delta, 0.0)
		shotgunShotTimer -= delta
		while shotgunShotTimer <= 0.0 and shotgunTime > 0.0:
			shotgunShotTimer += 0.01
			fire_shotgun()
	else:
		shootTimer -= delta
		if shootTimer <= 0:
			shootTimer += timeToShoot
			fire()
	var direction = Input.get_vector("left", "right", "up", "down")
	var finalvelocity = direction * movementSpeed
	if direction == Vector2.ZERO:
		velocity = velocity.move_toward(Vector2.ZERO, decelration * delta)
	else:
		velocity = velocity.move_toward(finalvelocity, acceleration * delta)
	move_and_slide()
	if Input.is_action_just_pressed("damage player(debug)"):
		hit(1)

func find_nearest_enemy():
	var enemies = get_tree().get_nodes_in_group("enemies")
	var nearest_enemy : Node = null
	var min_distance_squared : float = INF

	for enemy in enemies:
		if not "global_position" in enemy:
			continue

		var distance_squared = global_position.distance_squared_to(enemy.global_position)
		if distance_squared <= min_distance_squared:
			min_distance_squared = distance_squared
			nearest_enemy = enemy

	return nearest_enemy

func adrenalinBuff(adrenalin):
	var normalSpeed = baseSpeed + adrenalin * speedBuff
	movementSpeed = normalSpeed * (boost_multiplier if boost_time_left > 0.0 else 1.0)

	if adrenalin >= 9:
		bullet_speed = 1200.0 * 1.7
	else:
		bullet_speed = 1200.0

	timeToShoot = baseShootSpeed / max(adrenalin, 1)

func fire():
	var bullet = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet)
	shoot.play()
	bullet.global_position = global_position
	var direction = global_position.direction_to(get_global_mouse_position())
	bullet.look_at(get_global_mouse_position())
	bullet.linear_velocity = direction * bullet_speed

func fire_shotgun():
	var bullet = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
	var direction = global_position.direction_to(get_global_mouse_position())
	var spread = deg_to_rad(randf_range(-12.0, 12.0))
	direction = direction.rotated(spread)
	bullet.look_at(global_position + direction)
	bullet.linear_velocity = direction * bullet_speed

func hit(damage_amount: float) -> void:
	health_component.takeDamage(damage_amount)

func on_death():
	get_tree().reload_current_scene()
	print("YOU LOST YOU FOOL -cof, adityaviv4 2026")
