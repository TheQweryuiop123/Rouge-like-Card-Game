#Unused Scene for now sadly, making the cards bigger would require a larger refactor
#than I am willing to do for now, still potentially on the docket

class_name CardVisualsEnlarged
extends Control

@export var card: Card : set = set_card

@onready var panel: Panel = $Panel
@onready var cost: Label = $Cost
@onready var icon: TextureRect = $Icon
@onready var rarity: TextureRect = $Rarity
@onready var capacity: Label = $Capacity
@onready var label: Label = $Label
@onready var description: RichTextLabel = $Description


func set_card(value: Card) -> void:
	if not is_node_ready():
		await ready
	
	card = value
	
	if card.is_xcost():
		cost.text = "X"
	else:
		cost.text = str(card.cost)
	
	if card.is_upgraded:
		label.visible = true
	icon.texture = card.icon
	rarity.modulate = Card.RARITY_COLOURS[card.rarity]
	capacity.text = str(card.capacity)
	description.text = card.tooltip_text
