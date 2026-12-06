extends RichTextLabel

var grid : Node
var status : String

var descriptions = []

func describe():
	var description_instance = preload("res://ui/description.tscn").instantiate()
	if global_position.x + size.x * 0.5 > 450:
		description_instance.position = Vector2(48, 12)
	else:
		description_instance.position = Vector2(602, 12)
	description_instance.text = tr("status_" + status + "_title")
	description_instance.get_node("Body").text = tr("status_" + status + "_description")
	grid.add_sibling(description_instance)
	descriptions.append(description_instance)

func undescribe():
	for description_instance in descriptions:
		description_instance.queue_free()
	descriptions.clear()

func _on_mouse_entered() -> void:
	describe()

func _on_mouse_exited() -> void:
	undescribe()
