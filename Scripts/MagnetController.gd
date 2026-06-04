extends Node2D

signal pull(pos_x, pos_y)

var current_keycode := 65

@onready var label: Label = find_child("Label")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_randomize_keycode()
	_randomize_position()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label.text = OS.get_keycode_string(current_keycode)
	pass

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.keycode == current_keycode:
			pull.emit(position.x, position.y)
			_randomize_keycode()
			_randomize_position()

func _randomize_position() -> void:
			position.x = randf_range(40, 440)
			position.y = randf_range(40, 230)

func _randomize_keycode() -> void:
	var last_keycode = current_keycode
	current_keycode = randi_range(65,90)
	if last_keycode == current_keycode:
		_randomize_keycode()
