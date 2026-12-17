extends Node3D

var player_rotation:Vector3
@export var power:float
# Called when the node enters the scene tree for the first time.
func _init() -> void:
	
	rotation = player_rotation

func _ready() -> void:
	power = randf_range(5,6)
	for parts:RigidBody3D in self.get_children():
		parts.angular_damp = 1.5
		parts.gravity_scale = 0.6
		parts.set_collision_mask_value(2, true)
		parts.apply_impulse(parts.get_child(0).global_position * power, self.global_position)
	
	
	await get_tree().create_timer(10).timeout
	queue_free()
