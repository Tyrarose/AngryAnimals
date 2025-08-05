extends Node2D

const ANIMAL = preload("res://scenes/animal/animal.tscn")
const MAIN = preload("res://scenes/main/main.tscn")

@onready var animal_start: Marker2D = $AnimalStart

func _enter_tree() -> void:
	SignalHub.on_animal_died.connect(spawn_animal)
	#SignalHub.on_animal_hit_water.connect(water_splash)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_animal()

func spawn_animal() -> void:
	var animal = ANIMAL.instantiate()
	animal.position = animal_start.position
	add_child(animal)
	
func water_splash() -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("escape") == true:
		get_tree().change_scene_to_packed(MAIN)
