
class_name SpaceShipEnemy
extends CharacterBody2D



@export var speed: float = 200.0
@export var bullet_scene: PackedScene
@export var bullet_interval: float = 1.0

var bullet_timer: float = 0.0

func _process(delta):
	# --- Move DOWN ---
	global_position += Vector2(0, speed * delta)

	# --- Remove when off screen ---
	if global_position.y > get_viewport_rect().size.y + 50:
		queue_free()

	# --- Bullet shooting ---
	bullet_timer -= delta
	if bullet_timer <= 0:
		shoot_bullet()
		bullet_timer = bullet_interval

func shoot_bullet():
	if bullet_scene == null:
		return

	var bullet = bullet_scene.instantiate()
	var gun = $GunPoint

	# Add FIRST (important)
	get_tree().current_scene.add_child(bullet)

	# Then set position
	bullet.global_position = gun.global_position

	# Set direction and type
	bullet.direction = Vector2.DOWN
	bullet.shooter = bullet.ShooterType.ENEMY
