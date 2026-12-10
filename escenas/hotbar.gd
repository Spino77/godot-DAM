extends VBoxContainer

@onready var hotbar: SwiftGrid = $PanelContainer/MarginContainer/SwiftHotbar

var current_index = 0
var hotbar_open = true

func _physics_process(delta: float) -> void:
	if Input.is_action_just_released("scroll_down"):
		if current_index == 5:
			current_index = 0
		else:
			current_index = current_index + 1
		hotbar.select_slot(current_index)
	if Input.is_action_just_released("scroll_up"):
		if current_index == 0:
			current_index = 5
		else:
			current_index = current_index - 1	
		
		hotbar.select_slot(current_index)
		
	if Input.is_action_just_pressed("inventory"):
		if hotbar_open:
			hide()
			hotbar_open = false
		elif (!hotbar_open):
			show()
			hotbar_open = true



	#TERRIBLE POR FAVOR BUSCAR MANERA DE HACER ESTO MEJOR
	if Input.is_action_just_pressed("num1"):
		hotbar.select_slot(0)
	if Input.is_action_just_pressed("num2"):
		hotbar.select_slot(1)
	if Input.is_action_just_pressed("num3"):
		hotbar.select_slot(2)
	if Input.is_action_just_pressed("num4"):
		hotbar.select_slot(3)
	if Input.is_action_just_pressed("num5"):
		hotbar.select_slot(4)
	if Input.is_action_just_pressed("num6"):
		hotbar.select_slot(5)
	#if Input.is_action_just_pressed("num7"):
		#hotbar.select_slot(6)
	#if Input.is_action_just_pressed("num8"):
		#hotbar.select_slot(7)
	#if Input.is_action_just_pressed("num9"):
		#hotbar.select_slot(8)
	#if Input.is_action_just_pressed("num0"):
		#hotbar.select_slot(9)
