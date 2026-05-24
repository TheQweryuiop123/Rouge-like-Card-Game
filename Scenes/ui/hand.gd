class_name  Hand
extends HBoxContainer

@export var player: Player
@export var char_stats: CharacterStats

const card_ui := preload("res://Scenes/card-ui/card_ui.tscn")

#code for hand curve taken from https://forum.godotengine.org/t/can-hboxcontainer-elements-be-arranged-in-a-curve/74355/9

var radius: float = 300.0
var central_angle: float = 120.0
var start_position: Vector2 = Vector2(250,1500)
var gap_between_element: float = 20.0

func add_card(card: Card) -> void:
	var new_card_ui := card_ui.instantiate()
	add_child(new_card_ui)
	new_card_ui.reparent_requested.connect(_on_card_ui_reparent_requested)
	new_card_ui.card = card
	new_card_ui.parent = self
	new_card_ui.char_stats = char_stats
	new_card_ui.player_modifiers = player.modifier_handler
	Events.card_drawn.emit(new_card_ui)
	#print(get_child_count())
	Events.hand_size.emit(get_child_count())
	new_card_ui.card._on_drawn()
	#arrange_elements()
	#print(get_child_count())
	
	#testing code
	#new_card_ui.card.upgrade_card(Card.UpgradeType.ALPHA)
	#new_card_ui.card.upgrade_card(Card.UpgradeType.BETA)
	#new_card_ui.card.upgrade_card(Card.UpgradeType.GAMMA)
	#for drawcard: CardUI in new_card_ui.get_children():
	#	drawcard.upgrade_card(Card.UpgradeType.ALPHA)
	#print(new_card_ui.card.id)
	#print(new_card_ui.card.is_upgraded)
	#new_card_ui.card.cost = 100

func discard_card(card:CardUI) -> void:
	card.queue_free()
	Events.hand_size.emit(get_child_count())


func disable_hand() -> void:
	for card in get_children():
		card.disabled = true

func arrange_elements() -> void:
	print(get_child_count())
# Calculate the angular step
	var our_child_count = get_child_count()
	var step_angle = deg_to_rad(central_angle) / (our_child_count - 1)
	
	# Position each element
	for i in range(our_child_count):
		var angle = -deg_to_rad(central_angle) / 2 + i * step_angle
		var x = start_position.x + i * gap_between_element + radius * sin(angle)
		var y = start_position.y + radius * -cos(angle)
		
		var element = get_child(i) as CardUI
		element.position = Vector2(x, y)
		
		# Rotate the element to face upward along the curve
		element._rotate_card(angle)

func _on_card_ui_reparent_requested(child: CardUI) -> void:
	child.disabled = true
	child.reparent(self)
	var new_index := clampi(child.original_index, 0, get_child_count())
	move_child.call_deferred(child, new_index)
	child.set_deferred("disabled", false)

func _input(event: InputEvent) -> void:
	Events.hand_size.emit(get_child_count())
