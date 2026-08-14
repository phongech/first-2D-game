extends CharacterBody2D

const SPEED = 100.0
const JUMP_VELOCITY = -350.0
const DASH_SPEED = 180.0
const DASH_DURATION = 0.4

var is_dead = false
var is_dashing = false

@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	if is_dead:
		return
	#add gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if is_dashing:
		move_and_slide()
		return
		
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	
	#play animation
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")
		
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if Input.is_action_just_pressed("dash"):
		start_dash(delta)
		return
		
	move_and_slide()

func start_dash(delta):
	is_dashing = true
	
	var dash_direction = -1 if animated_sprite.flip_h else 1
	
	velocity.x = dash_direction * DASH_SPEED
	
	animated_sprite.play("dash") 
	
	await get_tree().create_timer(DASH_DURATION).timeout
	
	is_dashing = false
