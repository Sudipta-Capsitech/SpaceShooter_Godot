class_name GameUi
extends Control


@export var health_bar: ProgressBar
@export var score_label: Label

var score: int = 0

# Singleton reference (same as your C# static Instance)
static var instance

func _ready():
	instance = self

func set_max_health(max_health):
	if health_bar == null:
		return
	
	print("Set Max Health called")
	health_bar.max_value = max_health
	health_bar.value = max_health
	health_bar.modulate = Color.GREEN

func update_health(current_health):
	if health_bar == null:
		return

	health_bar.value = current_health
	print("Health bar update called")

	var percent = float(current_health) / float(health_bar.max_value)

	if percent > 0.6:
		health_bar.modulate = Color.GREEN
	elif percent > 0.2:
		health_bar.modulate = Color.YELLOW
	else:
		health_bar.modulate = Color.RED

func add_score(amount):
	score += amount
	update_score_ui()

func update_score_ui():
	if score_label == null:
		return

	score_label.text = "Score: " + str(score)
