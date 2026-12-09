class_name Main
extends Node2D

@export var array_losetas: Array[Loseta_Base]
@onready var dado = $CanvasLayer/dado
const PASO = 100   

func _ready():
	ControladorAutoload.activar_usada = true
	ControladorAutoload.rotar_usada = true
	rotar_losetas_azar()
	dado.resultado_de_dado.connect(_on_dado_resultado_de_dado)
	#contenedor_losetas.activar_loseta()
	for los in array_losetas:
		for cas in los.get_node("L_casilleros").get_children():
			cas.seleccionado.connect(_on_casillero_seleccionado)

func rotar_losetas_azar():
	for loseta in array_losetas:
		var rotacion = randi_range(0, 1)
		loseta.rotation_degrees = rotacion * 90
		print(loseta.rotation_degrees)

func _on_casillero_seleccionado(posicion):
	var distancia = $jugador.global_position.distance_to(posicion.global_position)
	print("distancia: ", distancia)
	if distancia > PASO * 2.0:
		print("muy lejos ", PASO * 1.8)
		return
	if ControladorAutoload.gastar_movimiento():
		$jugador.Moverme_a(posicion)
	
	ControladorAutoload.activar_usada = true
	ControladorAutoload.rotar_usada = true
	

func _input(event):
	if event.is_action_pressed("ui_accept"):
		ControladorAutoload.gastar_movimiento()


func _on_dado_resultado_de_dado(resultado):
	ControladorAutoload.establecer_movimientos(resultado)


func _on_activar_los_button_down():
	if ControladorAutoload.loseta_seleccionada == null:
		return
	ControladorAutoload.loseta_seleccionada.activar_loseta() # Replace with function body.
	

func _on_rotar_los_button_down():
	if ControladorAutoload.loseta_seleccionada == null:
		return
	ControladorAutoload.loseta_seleccionada.rotar_loseta() # Replace with function body.
	
