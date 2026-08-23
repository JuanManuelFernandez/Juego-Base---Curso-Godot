extends CharacterBody2D

const SPEED:float = 300.0
@onready var animaciones = $AnimatedSprite2D

var coins:int = 0
var vida:int = 20
var puedeAtacar:bool = true
var enemigoCol:bool = false
var enemy = null
var damage:int = 5
var puntos:int = 0

func _physics_process(delta: float) -> void:
	$CanvasLayer/vida.text = "vida: " + str(vida)
	$CanvasLayer/puntaje.text = "puntos: " + str(puntos)
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("ui_left", "ui_right")
	var directiony = Input.get_axis("ui_up", "ui_down")
	
	if direction:
		velocity.x = direction * SPEED
		animaciones.play("run")
		if direction > 0:
			animaciones.flip_h = false
		else:
			animaciones.flip_h = true
	else:
		animaciones.play("default")
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if directiony:
		velocity.y = directiony * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	game_over()
	move_and_slide()
	
func _input(event):
	if event.is_action_pressed("ui_accept"):
		if enemy != null:
			Ataque(enemy, damage)
	
func game_over() -> void:
	if vida <= 0: 
		queue_free()

func Ataque(enemy, damage) -> void:
	if(puedeAtacar):
		enemy.vidaEnemigo -= damage
		print("vida enemigo: ", enemy.vidaEnemigo)
		$Timer.start()
		puedeAtacar = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemigos"):
		enemigoCol = true
		enemy = body

func _on_timer_timeout() -> void:
	puedeAtacar = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("enemigos"):
		enemigoCol = false
