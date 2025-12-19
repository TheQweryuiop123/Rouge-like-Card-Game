class_name Campfire
extends Control

@export var char_stats: CharacterStats

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var rest_button: Button = $UILayer/UI/RestButton


func _on_rest_button_pressed() -> void:
	rest_button.disabled = true #disable the button to prevent spamming during fadeout
	char_stats.heal(ceili(char_stats.max_health*0.3))
	animation_player.play("fade_out")



func _on_upgrade_button_pressed() -> void:
	pass # Replace with function body. #TODO implement upgrades

#this is called from the animation player at the end of fade_out
func _on_fade_out_finished() -> void:
	Events.campfire_exited.emit()
