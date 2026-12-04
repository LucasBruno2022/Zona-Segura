class_name Loseta
extends Node2D

@onready var casilleros = $L_casilleros
@onready var frente = $frente
@onready var reves = $dorso

func _ready():
	frente.visible = false
	reves.visible = true
	casilleros.visible = false

#func _process(delta):
	#if Input.is_action_just_pressed("clic_izquierdo"):
		#activar_loseta()
		#obtener_markers()

func loseta_activada():
	casilleros.visible = frente.visible

func activar_loseta():
	frente.visible = !frente.visible
	reves.visible = !reves.visible
	loseta_activada()

func obtener_markers():
	var markers = []
	if not frente.visible:
		return markers
	for casillero in casilleros.get_children():
		markers.append(casillero.centro.global_position)
	return markers


func _on_button_button_down():
	rotation_degrees += 90 # Replace with function body.


func _on_button_2_button_down():
	activar_loseta()
