class_name Room
extends Resource

enum Type {NOT_ASSIGNED, MONSTER, TREASURE, CAMPFIRE, SHOP, BOSS, ELITE}

@export var type: Type
@export var row: int
@export var column: int
@export var position: Vector2
@export var next_rooms: Array[Room]
@export var selected := false
@export var horizontal_next_rooms: Array[Room]
@export var was_selected := false
#Only for monster/elite/boss rooms
@export var battle_stats: BattleStats



func _to_string() -> String:
	return "%s (%s)" % [column, Type.keys()[type][0]]
