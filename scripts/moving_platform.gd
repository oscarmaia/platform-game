extends AnimatableBody2D

var direction = 1
@export var speed = 100

@onready var ray_right: RayCast2D = $RayRight
@onready var ray_left: RayCast2D = $RayLeft

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if ray_right.is_colliding():
		direction = -1
	if ray_left.is_colliding():
		direction= 1
	position.x += direction * delta * speed
