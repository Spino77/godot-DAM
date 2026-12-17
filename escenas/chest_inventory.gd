extends VBoxContainer

#@export var health_potion: SwiftItemData = preload("res://items/health_potion.tres")

#Weapons
@export var axe: SwiftItemData = preload("res://items/axe.tres")
@export var longsword: SwiftItemData = preload("res://items/longsword.tres")
@export var shortsword: SwiftItemData = preload("res://items/short_sword.tres")
@export var mace: SwiftItemData = preload("res://items/mace.tres")

#Armour
@export var plate_armour: SwiftItemData = preload("res://items/plate_armour.tres")
@export var plate_greaves: SwiftItemData = preload("res://items/plate_greaves.tres")
@export var helmet: SwiftItemData = preload("res://items/helmet.tres")

#Rings
@export var gold_ruby_ring: SwiftItemData = preload("res://items/ruby_ring_gold.tres")
@export var silver_ruby_ring: SwiftItemData = preload("res://items/ruby_ring_silver.tres")

@onready var chest_grid: SwiftGrid = $PanelContainer/MarginContainer/SwiftGrid


func _ready() -> void:
	var item_list = []
	var chest_grid := chest_grid.swift_inventory
	
	#item_list.append(health_potion)
	item_list.append(axe)
	item_list.append(longsword)
	item_list.append(shortsword)
	item_list.append(mace)
	item_list.append(helmet)
	item_list.append(plate_armour)
	item_list.append(plate_greaves)
	item_list.append(gold_ruby_ring)
	item_list.append(silver_ruby_ring)

	var items_quantity = 4
	for i in items_quantity:
		var item_num = randi_range(1,item_list.size()) #here use a random when using more than 1 item z
		var item_stack = randi_range(1,1)
		chest_grid.try_add(item_list[item_num - 1], item_stack)
		chest_grid.try_move(0, randi_range(0,item_list.size()), item_stack)
