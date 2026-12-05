extends Node2D

@onready var ball = $ball
@onready var lives_label = $UI/lives

var max_balls = 3
var current_balls = 1

func _ready():
	# We use the 'ball' variable from the top of the script here
	ball.ball_lost.connect(_on_ball_lost)

func _on_ball_lost():
	current_balls -= 1
	
	if current_balls > 0:
		# Wait a moment for visual effect before resetting
		await get_tree().create_timer(1.5).timeout
		ball.reset_ball()
		update_ui()
	else:
		game_over()

func update_ui():
	lives_label.text = "Balls Left: " + str(current_balls)

func game_over():
	print("Game Over!")
	# Trigger your game over screen here
	set_process_input(false)

func _on_drain_body_entered(body: Node2D) -> void:
	print("DEBUG: The drain detected something: ", body.name) # <--- ADD THIS
	print("Ball hit the drain!") 
	if body.name == "ball": 
		ball.ball_lost.emit()
