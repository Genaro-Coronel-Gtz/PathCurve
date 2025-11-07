extends RigidBody3D

@export var leader: NodePath
@export var distance = 2.5

var leader_node: Node3D

func _ready():
	if leader:
		leader_node = get_node(leader)

func _physics_process(delta):
	if leader_node:
		var leader_transform = leader_node.global_transform
		var target_position = leader_transform.origin - leader_transform.basis.z * distance
		
		var current_transform = global_transform
		var new_transform = current_transform.interpolate_with(leader_transform, 0.1)
		new_transform.origin = target_position
		
		global_transform = new_transform
