extends CharacterBody2D

var velocidad:int = 100
var direction = null
var directiony = null

func _physics_process(delta) -> void:
	direction = Input.get_axis("ui_left", "ui_right")
	directiony = Input.get_axis("ui_up", "ui_down")
	
	velocity.x = direction * velocidad
	velocity.y = directiony * velocidad
	
	velocity.normalized()
	
	move_and_slide()
	
