extends Area2D

@onready var splash_sound: AudioStreamPlayer2D = $SplashSound

func _on_body_entered(body: Node2D) -> void:
	#print("bird entered the water")
	#SignalHub.emit_on_animal_hit_water()
	splash_sound.position = body.position
	splash_sound.play()
