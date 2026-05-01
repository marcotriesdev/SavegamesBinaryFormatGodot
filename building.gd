
extends StaticBody3D

@export var titulo : String
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label3D.text = titulo


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
