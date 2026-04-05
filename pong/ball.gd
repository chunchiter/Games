extends CharacterBody2D

var speed = 400.0
var direction = Vector2.ZERO

func _ready():
	await get_tree().create_timer(1.0).timeout
	reset_ball()

func reset_ball():
	position = get_viewport_rect().size / 2
	direction.x = [1, -1].pick_random()
	direction.y = [0.5, -0.5].pick_random()
	speed = 400.0

func _physics_process(delta):
	var collision = move_and_collide(direction * speed * delta)
	
	if collision:
		direction = direction.bounce(collision.get_normal())
		speed += 20
