extends Area3D

var fuel: float = 100
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	fuel -= 0.1


func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		if body.cold:
			print("warming up!")
			body.cold = false
			body.warming = true


func _on_body_exited(body: Node3D) -> void:
	if body is Player:
		if body.warming:
			print("cooling down!")
			body.cold = true
			body.warming = false
