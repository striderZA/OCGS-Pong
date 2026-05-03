extends CharacterBody2D

# PROTOTYPE - NOT FOR PRODUCTION
# Question: Can classic Pong core loop be recreated in Godot 4.6.2 with satisfying physics?
# Date: 2026-05-03

@export var speed: float = 500.0
@export var player_number: int = 1  # 1 = left (W/S), 2 = right (Up/Down)

const SCREEN_HEIGHT: int = 648
const PADDLE_HEIGHT: float = 100.0

func _physics_process(delta: float) -> void:
	var direction := 0.0
	if player_number == 1:
		if Input.is_key_pressed(KEY_W):
			direction -= 1.0
		if Input.is_key_pressed(KEY_S):
			direction += 1.0
	else:
		if Input.is_key_pressed(KEY_UP):
			direction -= 1.0
		if Input.is_key_pressed(KEY_DOWN):
			direction += 1.0

	velocity.y = direction * speed
	move_and_collide(velocity * delta)

	position.y = clamp(position.y, PADDLE_HEIGHT / 2, SCREEN_HEIGHT - PADDLE_HEIGHT / 2)
