class_name Casilleros
extends Node2D

@onready var centro = $centro
signal seleccionado(centro)


func _on_area_2d_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			seleccionado.emit(centro)
