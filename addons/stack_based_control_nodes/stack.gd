class_name Stack extends Control
## Holds a stack of control nodes, and enables push and pop. 
##
## Create a signal and connect that to push when constructing OR connect to pop when destructing.

@onready var stackMemory : Array[Plate] = []
var topScreen : Control

func _ready():
	add_to_group("stack")
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	

func connect_push(sign : Signal):
	sign.connect(push)


func connect_pop(sign : Signal):
	sign.connect(pop)


func push(screen : Plate):
	if stackMemory:
		topScreen.hide()

	stackMemory.append(screen)
	add_child(screen)
	connect_signals(screen)
	show_screen(screen)


func connect_signals(screen : Plate):
	connect_push(screen.push_requested)
	connect_pop(screen.pop_requested)


func pop():
	if not stackMemory:
		return
		
	var popped = stackMemory.pop_back()
	
	if stackMemory:
		show_screen(stackMemory.back())
	
	popped.hide()
	popped.queue_free()


func show_screen(screen : Control):
	if not screen:
		return

	topScreen = screen
	topScreen.show()
	
