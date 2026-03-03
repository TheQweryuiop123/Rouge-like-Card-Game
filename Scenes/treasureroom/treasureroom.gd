class_name Treasure
extends Control

@export var relic_handler: RelicHandler
@export var char_stats: CharacterStats

@onready var animation_player: AnimationPlayer = %AnimationPlayer

var found_relic: Relic

func _get_relics() -> void:
	if not char_stats:
		return
	
	var relics = char_stats.draftable_relics.relics.duplicate(true).filter(
		func(relic: Relic):
			var can_appear := relic.can_appear_in_chests(char_stats)
			var already_have_it := relic_handler.has_relic(relic.id)
			return can_appear and not already_have_it #for the time being, this allows the same relic to be offered more than once, will need to change if that is not desired later
	)
	if relics.is_empty():
		relics.append(char_stats.draftable_relics.circlet)
	found_relic = relics.pick_random()
	
#called from animation player after the open animation finishes
func _on_treasure_opened() -> void:
	Events.treasure_room_exited.emit(found_relic)

	
func _on_chest_gui_input(event: InputEvent) -> void:
	if animation_player.current_animation == "opening":
		return
	
	if event.is_action_pressed("left_mouse"):
		animation_player.play("opening")
