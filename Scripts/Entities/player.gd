extends CharacterBody2D

signal stat_point_added(shown_stat_points : int)
@onready var health_component: HealthComponent = $"Health Component"
@onready var sprite: Sprite2D = $Sprite



var speed = 400
var movement_stat_points : float = 1
var shown_stat_points : int = 0
var bullet_stat_points : float = 1

#Weapon stuff
var bullet_speed = 2000
var bullet_scene : PackedScene = preload("res://Scenes/Entiites/player/bullet.tscn")
@onready var shoot: Timer = $Shoot


func _ready() -> void:
	health_component.die.connect(on_death)
	

func _physics_process(delta):
	#movement
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed * movement_stat_points
	
	
	move_and_slide()
	
	
	
	if Input.is_action_just_pressed("damage player(debug)"):
		hit(1)
	
	######################################################################################################
	#This is purely for debugging final mechanic is meant to be XP based or something idk thats up to you
	if Input.is_action_just_pressed("stat_add(debug)"): 
		add_stat_point()
	######################################################################################################

func find_nearest_enemy(): #find the closest enemy, used for targeting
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

func to_the_max(): #When you hit the 11th stat level
	movement_stat_points = 10
	bullet_stat_points = 10


func add_stat_point():
		if shown_stat_points == 11:
			to_the_max()
		else:
			movement_stat_points += 0.3
			bullet_stat_points += 0.05
		print("stat ADDED")
		shown_stat_points += 1
		stat_point_added.emit(shown_stat_points)
		shoot.wait_time /= bullet_stat_points

#Shooty stuff
func fire():
	var enemy = find_nearest_enemy()
	if enemy == null:
		return
	
	var bullet = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet)
	
	bullet.global_position = global_position
	bullet.look_at(enemy.global_position)
	var direction = global_position.direction_to(enemy.global_position)
	bullet.linear_velocity = direction * bullet_speed
	print("fire in the hole")


func _on_shoot_timeout() -> void:
	fire()

######################################################################
#Health stuff
func hit(damage_amount: float) -> void:
	health_component.takeDamage(damage_amount)
	print("hit recieved" + str(damage_amount))
	

func on_death():
	get_tree().reload_current_scene()
######################################################################
