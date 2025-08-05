extends Control

@onready var level_label: Label = $MarginContainer/VBoxContainer/LevelLabel
@onready var attempts_label: Label = $MarginContainer/VBoxContainer/AttemptsLabel
@onready var complete: VBoxContainer = $MarginContainer/Complete
@onready var music: AudioStreamPlayer2D = $Music


var _attempts: int = -1

func _enter_tree() -> void:
	SignalHub.on_attempt_made.connect(attempt_made)
	SignalHub.on_cup_destroyed.connect(cup_destroyed)
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	level_label.text = "Level %s" % ScoreManager.level_selected
	attempt_made()


func attempt_made() -> void:
	_attempts += 1
	attempts_label.text = "Attempts %s" % _attempts

func cup_destroyed(remaining_cups: int) -> void:
	if remaining_cups == 0:
		complete.show()
		music.play()
		ScoreManager.set_score_for_level(
			ScoreManager.level_selected,
			_attempts
		)
