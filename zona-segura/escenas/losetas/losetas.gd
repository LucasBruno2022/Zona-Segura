class_name Loseta
extends Node2D


@onready var casilleros = $casilleros
@export var casillero: PackedScene
@export_range(1, 5) var columnas := 3
@export_range(1, 5) var filas := 3

@export var separacion := 128


func _ready():
	generar_casilleros()

func generar_casilleros():
	for x in range(columnas):
		for y in range(filas):
			var nuevo_casillero = casillero.instantiate()
			nuevo_casillero.position = Vector2(x * separacion,y * separacion)
			casilleros.add_child(nuevo_casillero)
