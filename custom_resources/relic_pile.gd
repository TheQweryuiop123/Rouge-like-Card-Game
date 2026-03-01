class_name Relic_Pile
extends Resource


@export var relics: Array[Relic] = []
var exportRelics: Array[Relic] = []

var circlet = preload("res://relics/circlet.tres") #fallback relic in case the player runs out of relics


func empty() -> bool:
	return relics.is_empty()



func get_relic() -> Relic:
	if relics.is_empty():
		return circlet 
	var relic = relics.pop_front()
	return relic


func shuffle() -> void:
	relics.shuffle()


func clear() -> void:
	relics.clear()


func _to_string() -> String:
	var _relic_strings: PackedStringArray = []
	for i in range(relics.size()):
		_relic_strings.append("%s: %s" % [i+1, relics[i].id])
	return "\n".join(_relic_strings)


func duplicate_with_arrays() -> Resource:
	var new_resource := self.duplicate(true)
	new_resource.exportCards = self.relics.duplicate(true)
	return new_resource
