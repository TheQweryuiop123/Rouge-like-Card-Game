class_name CouponsRelic
extends Relic

@export_range(1,100) var discount := 50

var relic_ui: RelicUI


func initialize_relic(_owner: RelicUI) -> void:
	Events.shop_entered.connect(add_shop_modifier.bind(_owner))
	relic_ui = _owner

func deactivate_relic(_owner: RelicUI) -> void:
	Events.shop_entered.disconnect(add_shop_modifier)


func add_shop_modifier(shop: Shop) -> void:
	relic_ui.flash()
	
	var shop_cost_modifier := shop.modifier_handler.get_modifier(Modifier.Type.SHOP_COST)
	assert(shop_cost_modifier, "No cost modifier in shop")
	
	var coupons_modifier_value := shop_cost_modifier.get_value("coupons")
	
	if not coupons_modifier_value:
		coupons_modifier_value = ModifierValue.create_new_modifer("coupons", ModifierValue.Type.PERCENT_BASED)
		coupons_modifier_value.percent_value = -1 * discount / 100.0
		shop_cost_modifier.add_new_value(coupons_modifier_value)
