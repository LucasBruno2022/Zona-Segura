extends Loseta_Base


func _on_area_2d_body_entered(body):
	if esta_activada:
		print("ganaste")
		get_tree().change_scene_to_file("res://escenas/menu/pantalla_gaste.tscn")
