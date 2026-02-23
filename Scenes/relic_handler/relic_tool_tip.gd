class_name RelicTooltip
extends Control

@onready var relic_icon: TextureRect = %RelicIcon
@onready var relic_description: RichTextLabel = %RelicDescription
@onready var back_button: Button = %BackButton


func _ready() -> void:
	back_button.pressed.connect(_on_back_button_pressed)
	GlobalVars.relic_is_open = false
	hide()
	
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and visible:
		GlobalVars.relic_is_open = false
		hide() 
	
	
func show_tooltip(relic: Relic) -> void:
	relic_icon.texture = relic.icon
	relic_description.text = relic.get_tooltip()
	show()
	
func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("left_mouse"):
		GlobalVars.relic_is_open = false
		hide()

func _on_back_button_pressed() -> void:
	GlobalVars.relic_is_open = false
	hide()
