extends Camera3D

@export var target: NodePath
var target_node: Node3D

func _ready():
	if target:
		target_node = get_node(target)

func _process(delta):
	if target_node:
		look_at(target_node.global_transform.origin)
