class_name Eldado
extends Node2D

signal resultado_de_dado(resultado)
var numero_de_dado
@onready var cara_dado = $cara_dado

func _ready():
	pass

func dado():
	numero_de_dado = randi_range(1,6)
	cara_dado.frame = numero_de_dado -1
	print("hola soy dado, saque: ", numero_de_dado)

func _on_button_button_down():
	dado()
	resultado_de_dado.emit(numero_de_dado) # Replace with function body.
