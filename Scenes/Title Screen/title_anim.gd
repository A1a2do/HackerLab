extends Label

@export var bounce_amp := 8.0
@export var bounce_speed := 3.0

var base_y: float
var time: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	base_y = position.y
	pivot_offset = size * 0.5
	
	resized.connect(func() -> void:
		pivot_offset = size * 0.5
		)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += delta
	
	position.y = base_y + sin(time * bounce_speed) * bounce_amp
	
