extends ColorRect

class_name Vignette
var m: ShaderMaterial = material

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func get_outer_radius() -> float:
	return m.get_shader_parameter("outerRadius")

func set_outer_radius(new_value: float):
	m.set_shader_parameter("outerRadius", new_value)
