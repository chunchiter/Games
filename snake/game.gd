extends Node2D

var tamaño_celda = 40
var celdas = 20 
var direccion = Vector2.RIGHT 
var body = [Vector2(10, 10), Vector2(9, 10), Vector2(8, 10)] 
var comida_pos = Vector2()
var poins = 0 

func _ready():
	nueva_comida()
	dibujar_serpiente()
	actualizar_interfaz() 

func dibujar_serpiente():
	var puntos = []
	for segmento in body:
		var pos_pixel = segmento * tamaño_celda + Vector2(tamaño_celda/2.0, tamaño_celda/2.0)
		puntos.append(pos_pixel)
	
	if has_node("snake"):
		$snake.points = puntos

func nueva_comida():
	comida_pos = Vector2(randi() % celdas, randi() % celdas)
	if has_node("Comida"):
		$Comida.position = comida_pos * tamaño_celda

# --- FUNCIÓN PARA ACTUALIZAR EL TEXTO EN PANTALLA ---
func actualizar_interfaz():
	if has_node("CanvasLayer/PuntosLabel"):
		$CanvasLayer/PuntosLabel.text = "Puntos: " + str(poins)
	
func _input(event):
	if event is InputEventKey and event.pressed:
		if event.is_action_pressed("ui_up"):
			direccion = Vector2.UP
		elif event.is_action_pressed("ui_down"):
			direccion = Vector2.DOWN
		elif event.is_action_pressed("ui_left"):
			direccion = Vector2.LEFT
		elif event.is_action_pressed("ui_right"):
			direccion = Vector2.RIGHT

func _on_timer_timeout():
	var nueva_cabeza = body[0] + direccion
	
	# Colisión con paredes
	if nueva_cabeza.x < 0 or nueva_cabeza.x >= celdas or nueva_cabeza.y < 0 or nueva_cabeza.y >= celdas:
		reiniciar_juego()
		return

	# Colisión con el cuerpo
	if nueva_cabeza in body:
		reiniciar_juego()
		return

	body.insert(0, nueva_cabeza)
	
	if nueva_cabeza == comida_pos:
		poins += 1
		actualizar_interfaz()
		nueva_comida()
		
		if $Timer.wait_time > 0.05:
			$Timer.wait_time -= 0.005
		print("Velocidad actual: ", $Timer.wait_time)
	else:
		body.pop_back()
	
	dibujar_serpiente()

func reiniciar_juego():
	get_tree().reload_current_scene()
