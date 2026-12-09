class_name Controlador
extends Node

var activar_usada: bool = true
var rotar_usada: bool = true
var movimientos_disponibles := 0
var loseta_seleccionada: Loseta_Base

func establecer_movimientos(cantidad):
	movimientos_disponibles = cantidad
	print("Movimientos disponibles: ", movimientos_disponibles)


func gastar_movimiento():
	if movimientos_disponibles <= 0:
		print("No quedan movimientos")
		return false

	movimientos_disponibles -= 1
	print("Movimientos restantes: ", movimientos_disponibles)
	return true

func seleccionar_loseta(loseta: Loseta_Base):
	if loseta_seleccionada:
		loseta_seleccionada.seleccionada = false

	loseta_seleccionada = loseta
	loseta.seleccionada = true
