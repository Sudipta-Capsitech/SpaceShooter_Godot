extends Area2D


@export var speed: float = 400.0

var direction: Vector2 = Vector2.UP
var shooter: int = 0   # will use enum below

# ENUM (same as your C#)
enum ShooterType {
	PLAYER,
	ENEMY
}

func _ready():
	body_entered.connect(_on_body_entered)

func _process(delta):
	# Move in direction
	position += direction.normalized() * speed * delta

	# Remove when off screen
	var screen_size = get_viewport_rect().size
	if position.y < -50 or position.y > screen_size.y + 50:
		queue_free()

func _on_body_entered(body):
	# Player bullet hits enemy
	if shooter == ShooterType.PLAYER and body is SpaceShipEnemy:
		print("Hit enemy!")
		
		if GameUi.instance:
			GameUi.instance.add_score(5)
		
		body.queue_free()
		queue_free()

	# Enemy bullet hits player
	if shooter == ShooterType.ENEMY and body is SpaceShip:
		body.take_damage(1)
		queue_free()
