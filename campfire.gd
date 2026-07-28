extends Area3D

class_name Campfire

var fuel: float = 100
var power: float = 0.25


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.campfire_power = power
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Global.campfire_power = power
	if fuel >= 0.001:
		$CPUParticles3D.emitting = true
		fuel -= 0.05
		$OmniLight3D.light_energy = fuel * 16/100
		power = fuel * 0.25/100
	else:
		fuel = 0.0001
		power = 0.0001
		$CPUParticles3D.emitting = false
	print("aa", $OmniLight3D.light_energy)
	print("power: ", Global.campfire_power)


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
