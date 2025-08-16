class_name Player
extends CharacterBody2D

# Velocidad de movimiento
@export var speed: float = 200.0

# Referencias a nodos hijos
@onready var sprite: Sprite2D = $Sprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D

## Maneja el movimiento del jugador en cruz (sin diagonal)
func handle_movement() -> void:
	var input_vector = Vector2.ZERO
	
	# Movimiento en cruz - no permite diagonales
	if Input.is_action_pressed("ui_left"):
		input_vector.x = -1
	if Input.is_action_pressed("ui_right"):
		input_vector.x = 1
	if Input.is_action_pressed("ui_up"):
		input_vector.y = -1
	if Input.is_action_pressed("ui_down"):
		input_vector.y = 1
	
	# Aplicar velocidad y movimiento
	velocity = input_vector * speed
	move_and_slide()

func _physics_process(delta):
	handle_movement()

func _physics(delta):
	handle_movement()

func _ready():
	print("Jugador inicializado - Solo movimiento")
