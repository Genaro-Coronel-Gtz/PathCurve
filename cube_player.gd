extends CharacterBody3D

# Velocidad de movimiento del cubo
var speed = 5.0
# Velocidad de rotación
var rotation_speed = 2.0

func _ready():
	print("Cubo listo para moverse con las flechas del teclado")

func _physics_process(delta):
	# Obtener el input del teclado
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	# Calcular la dirección de movimiento
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		# Aplicar velocidad
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
		
		# Solo rotar si hay movimiento lateral (izquierda/derecha)
		# No rotar si solo se mueve adelante/atrás (up/down)
		if abs(input_dir.x) > 0.1:  # Si hay input horizontal significativo
			rotation.y = lerp_angle(rotation.y, atan2(direction.x, direction.z), rotation_speed * delta)
	else:
		# Detener el movimiento cuando no hay input
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
	
	# Aplicar gravedad básica
	if not is_on_floor():
		velocity.y -= 9.8 * delta
	else:
		velocity.y = 0
	
	# Mover el personaje
	move_and_slide()
