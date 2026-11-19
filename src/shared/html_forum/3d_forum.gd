@tool
extends StaticBody3D

@export var title: String
@export_multiline var content: String
@export_multiline var comments: Array[String]
@export_tool_button("Create entry") var create = create_entry


func create_entry():
	var load = preload("res://shared/html_forum/entry_template.tscn")
	var entry = load.instantiate()
	entry.get_node("Container/Parent Entry/Title").text = title
	entry.get_node("Container/Parent Entry/HSplitContainer/Content").text = content
	if comments.is_empty():
		entry.get_node("Container/Comments").visible = false
	else:
		var comment = entry.get_node("Container/Comments/HSplitContainer")
		comment.get_node("Comment").text = comments[0]
		comments.remove_at(0)
		for comment_ in comments:
			var comment_d = comment.duplicate()
			entry.get_node("Container/Comments").add_child(comment_d)
			comment_d.get_node("Comment").text = comment_
			
	entry.set_name("Entry0")
	var entries_list = get_node("CollisionShape3D/Forum/Entries")
	var duplicate = entries_list.find_child("Entry0")
	if duplicate != null:
		entries_list.remove_child(duplicate)
	entries_list.add_child(entry)
	entries_list.move_child(entry,0)
	entry.set_owner(get_tree().edited_scene_root)
	

func _process(delta):
	if not Engine.is_editor_hint():
		pass
	
