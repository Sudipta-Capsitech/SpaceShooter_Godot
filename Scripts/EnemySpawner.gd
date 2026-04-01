extends Node2D


@export var enemy_scenes: Array[PackedScene] = []
@export var spawn_interval: float = 1.5

var timer: float = 0.0

func _process(delta):
	timer -= delta

	if timer <= 0:
		spawn_enemy()
		timer = spawn_interval

func spawn_enemy():
	if enemy_scenes.size() == 0:
		return

	# Pick random enemy scene
	var index = randi() % enemy_scenes.size()
	var scene = enemy_scenes[index]

	var enemy = scene.instantiate()

	var screen_size = get_viewport_rect().size
	var random_x = randf_range(50, screen_size.x - 50)

	# Add FIRST
	get_tree().current_scene.add_child(enemy)

	# Then set position
	enemy.global_position = Vector2(random_x, -50)
