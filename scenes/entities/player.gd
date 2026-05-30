extends CharacterBody3D

@export var speed: float = 5.4
@export var gravity: float = 9.8

@onready var camera = $Camera3D

var look_sensitivity: float = 0.03
var can_move := true

func _physics_process(delta) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta

	if can_move:
		var input = Vector2(Input.get_axis("left", "right"), Input.get_axis("forward", "backward"))
		var direction = (camera.global_transform.basis * Vector3(input.x, 0, input.y)).normalized()
		direction.y = 0 
		
		if direction.length() > 0.1:
			direction = direction.normalized()
			
			velocity.x = direction.x * speed
			velocity.z = direction.z * speed
		else:
			velocity.x = 0
			velocity.z = 0
	
	move_and_slide()
	
	var look_input = Vector2(Input.get_axis("ui_left", "ui_right"), Input.get_axis("ui_up", "ui_down"))
	camera.rotation.x += -look_input.y * look_sensitivity
	camera.rotation.y += -look_input.x * look_sensitivity
	
	camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-60), deg_to_rad(60))

func _process(_delta) -> void:
	$Camera3D/ui/fps.text = "%d" % Engine.get_frames_per_second()
