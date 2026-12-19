@tool
class_name IsTargetNearby
extends ConditionLeaf

@export var searched_group: StringName
@export_range(0.0, 100.0, 0.1) var custom_distance: float = 0.0

func tick(actor: Node, _blackboard: Blackboard) -> int:
	var desired_dist: float = actor.default_search_distance;
	if custom_distance != null:
		desired_dist = custom_distance

	if actor.is_group_member_nearby(searched_group, desired_dist):
		return SUCCESS
	return FAILURE
