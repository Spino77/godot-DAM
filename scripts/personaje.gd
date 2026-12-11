extends CharacterBody2D

#refer to other nodes
@onready var lbl_coords = $PlayerInterface/Label
@onready var inventory = $PlayerInterface/InventoryTest
@onready var animation = $AnimatedSprite2D
@onready var combo_timer = $ComboTimer


# Atributes
@export var speed: float = 200.0
@export var velocity_jump: float = -360.0
# Events
var max_jumps = 2
var jumps = 0
var attacking := false
var combo := 0

# Coordinates
var debug_toggle = true

func _ready() -> void:
	combo_timer.timeout.connect(_on_combo_timer_timeout)
	#inventory.hide()

func _physics_process(delta: float) -> void:
	apply_gravity(delta)
	coordinates()
	handle_jump()
	handle_movement()
	handle_attack()
	move_and_slide()
	update_animation()

func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y += 900 * delta

func handle_jump() -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = velocity_jump

func handle_movement() -> void:
	# Block movement while attacking
	#if attacking:
		#velocity.x = 0
		#return
	var dir = Input.get_axis("left","right")
	velocity.x = dir * speed * (0.3 if attacking else 1.0)
	if attacking:
		animation.flip_h = get_global_mouse_position().x < global_position.x
	elif dir != 0:
		animation.flip_h = dir <0

func handle_attack() -> void:
	if Input.is_action_just_pressed("attack") and not attacking:
		animation.flip_h = get_global_mouse_position().x < global_position.x
		attacking = true
		
		if is_on_floor():
			combo_timer.stop()
			# 3 combos
			combo = combo % 3 + 1
			# animation
			animation.play("combo"+str(combo))
			await animation.animation_finished
			attacking = false
			combo_timer.start()
		else:
			animation.play("air_attack")
			await animation.animation_finished
			attacking = false

func update_animation() -> void:
	if attacking:
		return
	if not is_on_floor():
		if velocity.y < 0:
			animation.play("jump")
		else:
			animation.play("fall")
	elif velocity.x != 0:
		animation.play("run")
	else:
		animation.play("idle")

func coordinates() -> void:
	if debug_toggle == true:
		lbl_coords.text = str((global_position / 32).round())

func _on_combo_timer_timeout() -> void:
	combo = 0
