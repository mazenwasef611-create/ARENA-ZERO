extends Node3D

@export var max_health: int = 100
var health: int

func _ready() -> void:
    health = max_health
    add_to_group("targets")

func take_damage(amount: int) -> void:
    health = maxi(health - amount, 0)
    if health == 0:
        queue_free()
