extends Loseta_Base


func _on_area_2d_body_entered(body):
	if esta_activada:
		print("ganaste")
		queue_free()
