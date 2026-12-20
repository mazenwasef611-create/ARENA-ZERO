extends CharacterBody3D

@export var move_speed: float = 6.0
@export var gravity: float = 18.0
@export var attack_range: float = 2.8
@export var attack_cooldown: float = 0.45

var attack_timer: float = 0.0

func _physics_process(delta: float) -> void:
    attack_timer = maxf(attack_timer - delta, 0.0)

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

    if Input.is_action_just_pressed("attack"):
        attack()

    move_and_slide()

func attack() -> void:
    if attack_timer > 0.0:
        return
    attack_timer = attack_cooldown

    for target in get_tree().get_nodes_in_group("targets"):
        if target is Node3D and global_position.distance_to(target.global_position) <= attack_range:
            if target.has_method("take_damage"):
                target.take_damage(25)
