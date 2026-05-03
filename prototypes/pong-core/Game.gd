extends Node2D

# PROTOTYPE - NOT FOR PRODUCTION
# Question: Can classic Pong core loop be recreated in Godot 4.6.2 with satisfying physics?
# Date: 2026-05-03

@onready var ball: CharacterBody2D = $Ball
@onready var paddle_left: CharacterBody2D = $PaddleLeft
@onready var paddle_right: CharacterBody2D = $PaddleRight
@onready var score_left: Label = $ScoreLeft
@onready var score_right: Label = $ScoreRight
@onready var ball_start_position: Vector2 = ball.position

var score_l := 0
var score_r := 0
const SCREEN_WIDTH: int = 1152
const SCREEN_HEIGHT: int = 648
const PADDLE_OFFSET: int = 50

func _ready() -> void:
	paddle_left.position.x = PADDLE_OFFSET
	paddle_right.position.x = SCREEN_WIDTH - PADDLE_OFFSET
	reset_ball()

func _process(_delta: float) -> void:
	if ball.position.x < -50:
		score_r += 1
		score_right.text = str(score_r)
		reset_ball()
	elif ball.position.x > SCREEN_WIDTH + 50:
		score_l += 1
		score_left.text = str(score_l)
		reset_ball()

func reset_ball() -> void:
	ball.position = ball_start_position
	ball.velocity = Vector2(300 if randf() > 0.5 else -300, randf_range(-200, 200))
