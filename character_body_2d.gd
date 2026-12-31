extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var rotation_velocity = 0

func _enter_tree() -> void:
	set_multiplayer_authority(name.to_int())

func _physics_process(delta: float) -> void:
	if !is_multiplayer_authority(): return
	
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	sprite_2d.rotation += rotation_velocity

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		
		if abs(rotation_velocity) <= 0.5:
			rotation_velocity += 0.05 * direction
			print(rotation_velocity)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED/10)
		rotation_velocity = move_toward(rotation_velocity, 0, 0.1)

	move_and_slide()
