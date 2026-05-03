extends CharacterBody2D

# PROTOTYPE - NOT FOR PRODUCTION
# Question: Can classic Pong core loop be recreated in Godot 4.6.2 with satisfying physics?
# Date: 2026-05-03

var speed: float = 450.0

func _physics_process(delta: float) -> void:
	var motion = velocity * delta
	var collision = move_and_collide(motion)
	if collision:
		var normal = collision.get_normal()
		velocity = velocity.bounce(normal)
		velocity = velocity.normalized() * speed
		var collider = collision.get_collider()
		if collider is CharacterBody2D:
			var paddle_pos = collider.global_position.y
			var ball_pos = global_position.y
			var hit_offset = (ball_pos - paddle_pos) / 50.0
			velocity.y = velocity.y + hit_offset * 100.0
			velocity = velocity.normalized() * speed

	if position.y < 10 or position.y > 638:
		velocity.y = -velocity.y
