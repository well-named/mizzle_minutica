extends OmniLight3D

@export var colors_list: Array[Color]
@export var speed: float = 0.5

var next_color: Color
var time_left: float = 1.0

# Called when the node enters the scene tree for the first time.
func _ready():
	_set_next_color()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	light_color = light_color.lerp(next_color, delta)
	time_left -= delta * speed
	if time_left <= 0:
		_set_next_color()

func _set_next_color():
	next_color = colors_list.pick_random()
	time_left = 1.0
