@tool
extends EditorPlugin

const MENU_MANAGER_NAME = "ControlStackManager"

func _enable_plugin() -> void:
	add_autoload_singleton(MENU_MANAGER_NAME, "res://addons/stack_based_control_nodes/stack_manager.gd")


func _disable_plugin() -> void:
	remove_autoload_singleton(MENU_MANAGER_NAME)
