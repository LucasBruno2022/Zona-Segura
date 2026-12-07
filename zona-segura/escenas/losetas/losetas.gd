class_name Loseta_Base
extends Node2D

@onready var casilleros = $L_casilleros
@onready var frente = $frente
@onready var reves = $dorso
var esta_activada: bool
var seleccionada: bool

func _ready():
	frente.visible = false
	reves.visible = true
	casilleros.visible = false
	esta_activada = false
	seleccionada = false

func activar_loseta():
	if esta_activada == true:
		print("esta activa putito")
		return
	if not ControladorAutoload.activar_usada:
		return
	if ControladorAutoload.gastar_movimiento():
		esta_activada = true
		frente.visible = true
		reves.visible = false
		casilleros.visible = frente.visible

func loseta_seleccionada():
	ControladorAutoload.seleccionar_loseta(self)

func obtener_markers():
	var markers = []
	if not frente.visible:
		return markers
	for casillero in casilleros.get_children():
		markers.append(casillero.centro.global_position)
	return markers

func rotar_loseta():
	if not esta_activada:
		return
	if not ControladorAutoload.rotar_usada:
		return
	if ControladorAutoload.gastar_movimiento():
		rotation_degrees += 90 # Replace with function body.

func _on_area_2d_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			var tween = create_tween()
			tween.tween_property(self, "scale", Vector2(3,3), 0.2).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
			tween.tween_property(self, "scale", Vector2.ONE, 0.2)
			loseta_seleccionada()# Replace with function body.
