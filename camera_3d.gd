extends Camera3D

@onready var pole = %pole
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	global_position.z = lerp(global_position.z,pole.global_position.z,0.2)
	global_position.x = lerp(global_position.x,pole.global_position.x,0.2)
	global_rotation.y = lerp_angle(global_rotation.y,pole.global_rotation.y,0.4)
