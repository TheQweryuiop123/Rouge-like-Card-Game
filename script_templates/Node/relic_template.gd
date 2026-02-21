# meta-name: Relic
# meta-description: Create a relic for use in the game
extends Relic

var member_var := 0


func initialize_relic(_owner: RelicUI) -> void:
	print("do things when obtaining the relic")


func activate_relic(_owner: RelicUI) -> void:
	print("this does stuff at times base on the Relic.Type")


func deactivate_relic(_owner: RelicUI) -> void:
	print("this is called when the relic is exiting the scene tree aka being deleted")
	print("event based relics need to disconnect from the event bus in this method")


#we can make unique (magic) tooltips per relic if desired
func get_tooltip() -> String:
	return tooltip
