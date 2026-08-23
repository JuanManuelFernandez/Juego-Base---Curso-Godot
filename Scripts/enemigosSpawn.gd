extends Node

@onready var enemy = preload("res://Escenas/enemigo.tscn")
@onready var spanw1 = $spawn1
@onready var spanw2 = $spawn2
@onready var spanw3 = $spawn3

func _on_timer_timeout() -> void:
	var enemyI = enemy.instantiate()
	match randi_range(1, 3):
		1:
			spanw1.add_child(enemyI)
		2:
			spanw2.add_child(enemyI)
		3:
			spanw3.add_child(enemyI)
