extends CharacterBody3D

# Velocidad de movimiento del vagón
var speed = 5.0
# Velocidad de rotación (en radianes por segundo)
var rotation_speed = 1.5

# Velocidad actual de avance/retroceso
var current_speed = 0.0

func _ready():
	print("Vagón de tren listo para moverse como un tren real")
	print("UP/DOWN: Avanzar/Retroceder | LEFT/RIGHT: Girar")

func _physics_process(delta):
	# Obtener inputs
	var forward_input = 0.0
	var rotation_input = 0.0
	
	# Control de avance/retroceso (UP/DOWN)
	if Input.is_action_pressed("ui_up"):
		forward_input = 1.0
	elif Input.is_action_pressed("ui_down"):
		forward_input = -1.0
	
	# Control de rotación (LEFT/RIGHT)
	if Input.is_action_pressed("ui_left"):
		rotation_input = 1.0
	elif Input.is_action_pressed("ui_right"):
		rotation_input = -1.0
	
	# Aplicar rotación
	if rotation_input != 0:
		rotation.y += rotation_input * rotation_speed * delta
	
	# Calcular velocidad de avance
	current_speed = forward_input * speed
	
	# Calcular dirección hacia adelante basada en la rotación actual
	# Cambiado: ahora usa +transform.basis.z para invertir la dirección
	var forward_direction = transform.basis.z
	
	# Aplicar velocidad en la dirección que mira el vagón
	velocity.x = forward_direction.x * current_speed
	velocity.z = forward_direction.z * current_speed
	
	# Aplicar gravedad básica
	if not is_on_floor():
		velocity.y -= 9.8 * delta
	else:
		velocity.y = 0
	
	# Mover el vagón
	move_and_slide()
