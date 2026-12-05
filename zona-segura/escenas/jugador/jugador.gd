class_name Player
extends CharacterBody2D

var destino: Marker2D
var velocidad:= 100
@export var posicion_inicial: Vector2 


func _physics_process(delta):
	if destino == null:
		return
	var posicion = destino.global_position
	var distancia = global_position.distance_to(posicion)
	if distancia > 5:
		velocity = global_position.direction_to(posicion) * velocidad
	else:
		velocity = Vector2.ZERO
	move_and_slide()

func Moverme_a(posicion):
	destino = posicion
	print("[soy jugador] yendo a casillero, ", posicion)
