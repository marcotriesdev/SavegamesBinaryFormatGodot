extends StaticBody3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	print(name)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation.y += 0.05


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.addscore(1)
		body.addkill(get_path())
		queue_free()
