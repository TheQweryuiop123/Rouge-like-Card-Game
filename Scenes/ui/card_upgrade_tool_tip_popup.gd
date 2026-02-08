class_name CardUpgradeTooltipPopup
extends Control

const CARD_MENU_UI_SCENE := preload("res://Scenes/ui/card_menu_ui.tscn")

@export var background_color : Color = Color("000000b0")
@export var upgradecard : Card

@onready var background: ColorRect = $Background
@onready var tooltip_card: CenterContainer = %TooltipCard
@onready var card_description: RichTextLabel = %CardDescription
@onready var alpha_upgrade: Button = %AlphaUpgrade
@onready var beta_upgrade: Button = %BetaUpgrade
@onready var gamma_upgrade: Button = %GammaUpgrade
@onready var animation_player: AnimationPlayer = %AnimationPlayer


func _ready() -> void:
	for card: CardMenuUI in tooltip_card.get_children():
		card.queue_free()
	
	background.color = background_color
	
	alpha_upgrade.pressed.connect(_on_alpha_pressed)
	beta_upgrade.pressed.connect(_on_beta_pressed)
	gamma_upgrade.pressed.connect(_on_gamma_pressed)

func show_tooltip(card: Card) -> void:
	var new_card := CARD_MENU_UI_SCENE.instantiate() as CardMenuUI
	tooltip_card.add_child(new_card)
	new_card.card = card
	new_card.tooltip_requested.connect(hide_tooltip.unbind(1))
	card_description.text = card.get_default_tooltips()
	
	alpha_upgrade.text = card.alpha_tooltip_text
	beta_upgrade.text = card.beta_tooltip_text
	gamma_upgrade.text = card.gamma_tooltip_text
	upgradecard = card
	
	if card.has_beta_upgrade == false:
		beta_upgrade.hide()
	if card.has_gamma_upgrade == false:
		gamma_upgrade.hide()
	show()


func hide_tooltip() -> void:
	if not visible:
		return
	
	for card: CardMenuUI in tooltip_card.get_children():
		card.queue_free()
	
	hide()

func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("left_mouse"):
		hide_tooltip()

func _on_alpha_pressed() -> void:
	alpha_upgrade.disabled = true
	upgradecard.upgrade_card(Card.UpgradeType.ALPHA)
	hide_tooltip()
	animation_player.play("fade_out")

func _on_beta_pressed() -> void:
	beta_upgrade.disabled = true
	upgradecard.upgrade_card(Card.UpgradeType.BETA)
	hide_tooltip()
	animation_player.play("fade_out")

func _on_gamma_pressed() -> void:
	gamma_upgrade.disabled = true
	upgradecard.upgrade_card(Card.UpgradeType.GAMMA)
	hide_tooltip()
	animation_player.play("fade_out")

func _on_fade() -> void:
	Events.campfire_exited.emit()
