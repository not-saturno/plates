@abstract
class_name Plate extends Control

signal push_requested(scene : Plate)
signal pop_requested

func request_push(scene : Plate):
	push_requested.emit(scene)

func request_pop():
	pop_requested.emit()
