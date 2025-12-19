# meta-name: Status
# meta-description: Create a status can that be applied to a target
class_name newstatus
extends Status

var member_var := 0


func initialize_status(_target: Node) -> void:
	print("does status on %s" % _target)


func apply_status(_target: Node) -> void:
	print("it targets %s" % _target)
	print("it does %s something" % member_var)
	
	status_applied.emit(self)
