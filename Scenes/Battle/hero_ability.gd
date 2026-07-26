class_name HeroAbility
extends Control

@export var character: CharacterStats

@onready var label: Label = %Label

func _ready() -> void:
	label.text = str(0)
	label.hide()
	Events.player_hand_drawn.connect(_update_label)

func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("left_mouse") and (int(label.text) == 0):
		_activate_ability()


func _activate_ability() -> void:
		var player := owner.get_tree().get_nodes_in_group("player_handler")
		var player_access := player[0] as PlayerHandler
		if character.character_name == str("Warrior"):
				player_access.discard_cards_no_signal()
				await get_tree().create_timer(1).timeout
				player_access.draw_cards_no_signal(3)
		elif character.character_name == str("Assassin"):
			pass
		elif character.character_name == str("Wizard"):
			pass
		else:
			print("not the warrior")
		label.text = str(3)
		label.show()
	

func  _update_label() -> void:
	if int(label.text) == 0:
		label.hide()
		return
	else:
		var current_val = int(label.text)
		current_val = current_val - 1
		label.text = str(current_val)
		if current_val == 0:
			label.hide()
			return
		else:
			label.text = str(current_val)
		
