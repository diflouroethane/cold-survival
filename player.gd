extends CharacterBody3D

class_name Player

var SPEED: float = 10.0
const JUMP_VELOCITY = 4.5
var sensi = 0.005
var temp: float = 100
var radius_percent: float
var cold: bool = true
var warming: bool = false
var holding_logs = false

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	pass

func _physics_process(delta: float) -> void:
	$CameraPivot/HoldingLogs.visible = holding_logs
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	SPEED = temp/10
	
	if Input.is_action_just_pressed("ui_up"):
		if temp != 100:
			temp+=1
	
	if Input.is_action_just_pressed("ui_down"):
		if temp != 0:
			temp-=1
	temp = clampf(temp, 0.5, 100)
	if cold:
		temp -= 0.1
		#print(temp)
	elif warming:
		temp += Global.campfire_power
		#print(temp)
	#temp -= 0.1
	radius_percent = temp * 5/100
	#print(radius_percent)
	Global.vignette.set_outer_radius(radius_percent)
	move_and_slide()
	
	if Input.is_action_just_pressed("grab"):
		if $CameraPivot/RayCast3D.is_colliding():
			var obj = $CameraPivot/RayCast3D.get_collider()
			if obj is Logs:
				holding_logs = true
				obj.supply -= 1
				#obj.queue_free()
				print("got logs!")
			if obj is Fire:
				holding_logs = false
				obj.fuel_it()
				print("fueled fire!")

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		$CameraPivot.rotate_x(-event.relative.y * sensi)
		$CameraPivot.rotation.x = clampf($CameraPivot.rotation.x, deg_to_rad(-75), deg_to_rad(75))
		rotate_y(-event.relative.x  * sensi)
