extends CharacterBody2D

const SPEED = 50.0
@onready var animaciones = $AnimatedSprite2D

var player = null
var playerColision: bool = false
var vidaEnemigo:int = 20
var damage:int = 3
var puedeMoverse:bool = true

func _ready():
	player = get_node("/root/Node2D/Jugador/jugador")
	
func _physics_process(delta: float) -> void:
	if player != null and puedeMoverse:
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * SPEED
		animaciones.play("run")
		if velocity.x > 0:
			animaciones.flip_h = false
		else:
			animaciones.flip_h = true
			
		move_and_slide()
	Muerte()
	
func Ataque(player:CharacterBody2D, damage:int) -> void:
	if player != null:
		player.vida -= damage
		print("vida jugador: ", player.vida)
		$Timer.start()
	else:
		return

func Muerte() -> void:
	if vidaEnemigo == 0:
		player.puntos += 1
		queue_free()  

func _on_area_2d_body_entered(body: Node2D):
	if body.name == "jugador":
		puedeMoverse = false
		playerColision = true
		animaciones.play("default")
		Ataque(player, damage)
	
func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "jugador":
		playerColision = false
		puedeMoverse = true

func _on_timer_timeout() -> void:
	if playerColision and player != null:
		Ataque(player, damage)
	else:
		return
	
