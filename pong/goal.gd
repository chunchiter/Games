extends Node2D

var puntos_j1 = 0
var puntos_j2 = 0


@onready var marcador = $CanvasLayer/Label 

func _on_arco_derecho_body_entered(body):
	if body.name == "Ball":
		puntos_j1 += 1
		actualizar_marcador()
		body.reset_ball() 

func _on_arco_izquierdo_body_entered(body):
	if body.name == "Ball":
		puntos_j2 += 1
		actualizar_marcador()
		body.reset_ball()

func actualizar_marcador():
	marcador.text = str(puntos_j1) + " - " + str(puntos_j2)
