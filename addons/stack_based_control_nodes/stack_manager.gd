extends Node

var stack : Stack

func StartPlate(plate : Control):
	FindStack()
	stack.push(plate)

func StartStack():
	stack = Stack.new()
	var canvas_layer = get_tree().current_scene.find_child("CanvasLayer", true)
	
	if not canvas_layer:
		assert(canvas_layer != null, "ERROR: Canvas Layer Not Found!")
	
	canvas_layer.add_child(stack)

func FindStack():
	if stack:
		return
	
	var stack_in_tree = get_tree().get_nodes_in_group("stack")
	if stack_in_tree:
		push_error("Stack not initialized, found Stack node in tree..")
		stack = stack_in_tree[0]
		return

	StartStack()
