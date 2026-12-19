@tool
class_name IsTargetNearby
extends ConditionLeaf

@export var searched_group: StringName

func tick(actor: Node, _blackboard: Blackboard) -> int:
	if actor.is_group_member_nearby(searched_group):
		return SUCCESS
	return FAILURE
