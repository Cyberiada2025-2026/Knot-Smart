class_name StringUtilities


static func node_name_to_snake_case(text: String) -> String:
	var ret := ""

	if text[0].to_lower() != text[0]:
		text[0] = text[0].to_lower()

	for character in text:
		if character == " ":
			ret += "_"
		elif character.to_lower() != character:
			ret += "_" + character.to_lower()
		else:
			ret += character
	return ret
