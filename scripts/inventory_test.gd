extends VBoxContainer

@export var health_potion: SwiftItemData = preload("res://items/health_potion.tres")
@onready var player_grid: SwiftGrid = $PanelContainer/MarginContainer/SwiftGrid

var inventory_open = false

func _ready() -> void:
	var player_grid := player_grid.swift_inventory
	hide()

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("inventory"):
		if inventory_open:
			hide()
			inventory_open = false
		elif (!inventory_open):
			show()
			inventory_open = true
