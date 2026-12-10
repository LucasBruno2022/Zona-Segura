extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_button_button_down():
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://escenas/menu/menu.tscn")


func _on_boton_2_button_down():
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://escenas/main_de_prueba/escena_prueba.tscn")
	
