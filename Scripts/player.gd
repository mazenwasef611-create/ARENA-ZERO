extends CharacterBody3D

@export var move_speed: float = 6.0
@export var gravity: float = 18.0

func _physics_process(delta: float) -> void:
    var input_dir := Vector2(
        Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
        Input.get_action_strength("move_back") - Input.get_action_strength("move_forward")
    )
    input_dir = input_dir.normalized()

    var direction := Vector3(input_dir.x, 0.0, input_dir.y)
    velocity.x = direction.x * move_speed
    velocity.z = direction.z * move_speed

    if not is_on_floor():
        velocity.y -= gravity * delta
    else:
        velocity.y = 0.0

    move_and_slide()
