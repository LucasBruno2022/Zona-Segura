class_name Eldado
extends Node2D

var numero_de_dado
@onready var cara_dado = $cara_dado

func _ready():
	pass

func dado():
	numero_de_dado = randi_range(1,6)
	cara_dado.frame = numero_de_dado -1
	print("hola soy dado, saque: ", numero_de_dado)


func _on_button_pressed():
	dado()
