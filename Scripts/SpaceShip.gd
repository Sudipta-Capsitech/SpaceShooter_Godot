class_name SpaceShip
extends CharacterBody2D

@export var speed: float = 10.0
@export var bullet_scene: PackedScene
@export var fire_rate: float = 0.2
@export var max_health: int = 5
@export var ui_manager: Node   # assign your UI node here

var current_health: int
var shoot_timer: float = 0.0
var target_x: float
var is_dragging: bool = false
var can_take_damage: bool = true

func _ready():
	target_x = global_position.x
	current_health = max_health
	
	if ui_manager:
		ui_manager.set_max_health(max_health)
	
	print("Player Health: ", current_health)

func _input(event):
	# 📱 Touch start/stop
	if event is InputEventScreenTouch:
		is_dragging = event.pressed

	# 📱 Swipe
	if event is InputEventScreenDrag:
		target_x = event.position.x

	# 🖱 Mouse click
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			is_dragging = event.pressed

	# 🖱 Mouse drag
	if event is InputEventMouseMotion and is_dragging:
		target_x = event.position.x

func _process(delta):
	move_to_x(delta)

	shoot_timer -= delta

	if is_dragging and shoot_timer <= 0:
		shoot()
		shoot_timer = fire_rate

func move_to_x(delta):
	var screen_size = get_viewport_rect().size

	var margin = 40.0
	var left_limit = margin
	var right_limit = screen_size.x - margin

	if left_limit >= right_limit:
		return

	var clamped_x = clamp(target_x, left_limit, right_limit)

	var pos = global_position
	pos.x = lerp(pos.x, clamped_x, speed * delta)

	global_position = pos

func shoot():
	if bullet_scene == null:
		print("❌ BulletScene not assigned!")
		return

	var bullet = bullet_scene.instantiate()

	var gun = $GunPoint

	get_tree().current_scene.add_child(bullet)

	bullet.global_position = gun.global_position
	bullet.direction = Vector2.UP
	bullet.shooter = "player"   # use string or enum equivalent

func take_damage(damage):
	current_health -= damage
	
	if ui_manager:
		ui_manager.update_health(current_health)

	if current_health <= 0:
		die()

func die():
	print("Player Dead!")
	queue_free()
