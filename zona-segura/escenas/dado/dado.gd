extends Node2D

var numero_de_dado

func _ready():
	pass

func dado():
	numero_de_dado = randi_range(1,6)
	print("hola soy dado, saque: ", numero_de_dado)

func _on_button_button_down():
	dado()
