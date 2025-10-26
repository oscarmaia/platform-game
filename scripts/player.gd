extends CharacterBody2D


@export var SPEED = 300.0
@export var JUMP_VELOCITY = -400.0
@onready var game = get_tree().get_root().get_node("Game")

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
func increase_score(points:int):
	game.score+=points
	print(game.score)

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input directieon and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		if direction > 0:
			animated_sprite.play("run")
			animated_sprite.flip_h = false
		if direction < 0:
			animated_sprite.play("run")
			animated_sprite.flip_h = true
		velocity.x = direction * SPEED
	else:
		animated_sprite.play("idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if not is_on_floor():
		velocity += get_gravity() * delta
		animated_sprite.play("jump")

	move_and_slide()
