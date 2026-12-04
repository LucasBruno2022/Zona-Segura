extends Node2D

@onready var loseta = $losetas

# Called when the node enters the scene tree for the first time.
func _ready():
	loseta.activar_loseta()
	for cas in $losetas/L_casilleros.get_children():
		cas.seleccionado.connect(_on_casillero_seleccionado)


func _on_casillero_seleccionado(posicion):
	$jugador.Moverme_a(posicion)
